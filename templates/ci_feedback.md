# CI Failure Report

The following CI checks failed:

{% for check in failed_checks %}
## {{ check.name }}
- **State:** {{ check.state }}
- **Conclusion:** {{ check.conclusion }}
{% endfor %}

Please fix these issues and run `agenttree next` to re-submit for CI.
