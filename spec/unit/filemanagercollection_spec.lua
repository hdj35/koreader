describe("FileManagerCollection module", function()
    local FileManagerCollection
    setup(function()
        require("commonrequire")
        FileManagerCollection = require("apps/filemanager/filemanagercollection")
    end)

    describe("isItemMatch()", function()
        local books = {
            ["a.epub"] = { keywords = "Fantasy\nAdventure", authors = "Alice\nBob", language = "en-US", series = "Saga\nTome" },
            ["b.epub"] = { keywords = "Fantasy" },
            ["c.epub"] = { keywords = "Science\n" },
        }
        local function genColl(props)
            return setmetatable({
                match_table = { props = props },
                ui = { bookinfo = { getDocProps = function(_, file) return books[file] end } },
            }, { __index = FileManagerCollection })
        end
        local function matchingFiles(coll)
            local files = {}
            for _, file in ipairs({ "a.epub", "b.epub", "c.epub" }) do
                if coll:isItemMatch({ file = file }) then
                    table.insert(files, file)
                end
            end
            return files
        end

        it("should match a book having the keyword among others", function()
            assert.are.same({ "a.epub", "b.epub" }, matchingFiles(genColl({ keywords = "Fantasy" })))
        end)
        it("should match a book having the author among others", function()
            assert.are.same({ "a.epub" }, matchingFiles(genColl({ authors = "Bob" })))
        end)
        it("should match the lowercased language listed in the filter", function()
            assert.are.same({ "a.epub" }, matchingFiles(genColl({ language = "en-us" })))
        end)
        it("should match books without the property", function()
            assert.are.same({ "b.epub", "c.epub" }, matchingFiles(genColl({ authors = FileManagerCollection.empty_prop })))
        end)
        it("should ignore a trailing newline", function()
            assert.are.same({ "c.epub" }, matchingFiles(genColl({ keywords = "Science" })))
        end)
        it("should not split series", function()
            assert.are.same({}, matchingFiles(genColl({ series = "Saga" })))
        end)
    end)

    describe("Kindle bookshelf search", function()
        it("matches title and author from a cached search index", function()
            local book_info_calls = 0
            local coll = setmetatable({
                booklist_menu = { path = "__kindle_bookshelf__" },
                kindle_bookshelf_search_query = "ada lovelace",
                kindle_bookshelf_search_index = {},
                ui = {
                    coverbrowser = {
                        getBookInfo = function(_, file)
                            book_info_calls = book_info_calls + 1
                            assert.are.equal("a.epub", file)
                            return { title = "Analytical Engine", authors = "Ada Lovelace" }
                        end,
                    },
                },
            }, { __index = FileManagerCollection })

            assert.is_true(coll:isItemMatch({ file = "a.epub", text = "notes.epub" }))
            assert.are.equal(1, book_info_calls)

            coll.kindle_bookshelf_search_query = "missing author"
            assert.is_false(coll:isItemMatch({ file = "a.epub", text = "notes.epub" }))
            assert.are.equal(1, book_info_calls)
        end)
    end)
end)
