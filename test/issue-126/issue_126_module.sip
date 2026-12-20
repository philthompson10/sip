// The SIP implementation of the issue_126_module test module.  Note that the
// issue meant that this module wouldn't build.


%Module(name=issue_126_module, gil_use="NotUsed",
        multi_interpreter_support="PerInterpreterGILSupported")

%MinimumABIVersion "12.0"
%MinimumABIVersion "13.0"
%MinimumABIVersion "14.0"


%ModuleHeaderCode
class Shared
{
public:
    static Shared *create() { return new Shared(); }

protected:
    virtual ~Shared() {}
};
%End


class Shared
{
public:
    static Shared *create() /Factory/;

protected:
    virtual ~Shared();
};
