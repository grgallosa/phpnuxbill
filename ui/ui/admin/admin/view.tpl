{include file="sections/header.tpl"}
<!-- user-edit -->

<form class="form-horizontal">
    <div class="row">
        {if $d['user_type'] == "Sales"}<div class="col-sm-6 col-md-6">{else}<div class="col-md-6 col-md-offset-3">{/if}
                <div
                    class="panel panel-{if $d['status'] != 'Active'}danger{else}primary{/if} panel-hovered panel-stacked mb30">
                    <div class="panel-body">
                        <div class="nux-profile-head">
                            <a href="{$app_url}/{$UPLOAD_PATH}{$d['photo']}" target="foto">
                                <img src="{$app_url}/{$UPLOAD_PATH}{$d['photo']}.thumb.jpg"
                                    onerror="this.src='{$app_url}/{$UPLOAD_PATH}/admin.default.png'" class="img-circle nux-profile-avatar" alt="Foto">
                            </a>
                            <div class="nux-profile-name">{$d['fullname']}</div>
                            <div class="nux-profile-sub">{$d['user_type']}</div>
                        </div>
                        <div class="nux-profile-meta">
                            <span><i data-lucide="at-sign"></i>{$d['username']}</span>
                            {if $d['phone'] neq ''}<span><i data-lucide="phone"></i>{$d['phone']}</span>{/if}
                            {if $d['email'] neq ''}<span><i data-lucide="mail"></i>{$d['email']}</span>{/if}
                        </div>
                        <ul class="list-group list-group-unbordered nux-profile-contacts">
                            <li class="list-group-item">
                                <b><i data-lucide="map-pin"></i>{Lang::T('City')}</b> <span class="pull-right">{$d['city']}</span>
                            </li>
                            <li class="list-group-item">
                                <b><i data-lucide="map-pinned"></i>{Lang::T('Sub District')}</b> <span class="pull-right">{$d['subdistrict']}</span>
                            </li>
                            <li class="list-group-item">
                                <b><i data-lucide="landmark"></i>{Lang::T('Ward')}</b> <span class="pull-right">{$d['ward']}</span>
                            </li>
                            <li class="list-group-item">
                                <b><i data-lucide="history"></i>{Lang::T('Last Login')}</b> <span class="pull-right">{if $d['last_login']}{Lang::dateTimeFormat($d['last_login'])}{else}&mdash;{/if}</span>
                            </li>
                        </ul>
                    </div>
                    <div class="panel-footer nux-card-footer">
                        <div class="nux-form-actions">
                            <a href="{Text::url('settings/users-edit/', $d['id'])}"
                                class="btn btn-primary">{Lang::T('Edit')}</a>
                            <a href="{Text::url('settings/users')}" class="btn btn-default">{Lang::T('Cancel')}</a>
                        </div>
                    </div>
                </div>
            </div>
            {if $d['user_type'] == "Sales" && $d['root'] neq ''}
                <div class="col-sm-6 col-md-6">
                    <div class="panel panel-success">
                        <div class="panel-heading">Agent - {$agent['fullname']}</div>
                        <div class="panel-body">
                            <ul class="list-group list-group-unbordered nux-profile-contacts">
                                <li class="list-group-item">
                                    <b>{Lang::T('Phone Number')}</b> <span class="pull-right"><a
                                            href="tel:{$agent['phone']}">{$agent['phone']}</a></span>
                                </li>
                                <li class="list-group-item">
                                    <b>{Lang::T('Email')}</b> <span class="pull-right"><a
                                            href="mailto:{$agent['email']}">{$agent['email']}</a></span>
                                </li>
                                <li class="list-group-item">
                                    <b>{Lang::T('City')}</b> <span class="pull-right">{$agent['city']}</span>
                                </li>
                                <li class="list-group-item">
                                    <b>{Lang::T('Sub District')}</b> <span class="pull-right">{$agent['subdistrict']}</span>
                                </li>
                                <li class="list-group-item">
                                    <b>{Lang::T('Ward')}</b> <span class="pull-right">{$agent['ward']}</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            {/if}
        </div>
</form>
{include file="sections/footer.tpl"}