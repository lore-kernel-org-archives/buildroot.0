Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3E0606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 01:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lkra4CiC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8EFA4062C;
	Tue,  8 Dec 2026 01:30:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wTBHYYX9ZGc0; Tue,  8 Dec 2026 01:30:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A14C4059E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693425;
	b=Qn1sbd3iDAag9xronuUvKtX3n3ptOBr8e0Fuww9H8aTJP9yvPDbtxVXSt0qWF3ixo8PG
	 uqa2aTfJmTp2DMwEaDLxsmyjx7hVR6/SarYuobHmJaBuc0e35wmArlqHlhxQWIHsSes/l
	 6pnfl6PBT1OtZlWWGYHTA8YpUiYvoaMrxbHbiA3pWqcfcnQ0p9Aao2F4/QeyI18VQ7Fps
	 R7JEKclBXUa2s/aAklU4WyjAngWYPbN4WQPk6Ea7xiYBdqMg8Jqaj5db1F+f+4KI0GXRu
	 iXc0fakmeSdzViaC39JHvkAs/5+qle9tFvc/B2g0co2K8UuhTbvoi02HqOjtv2Ggxtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=HxSC6fkoOJhC5rvlnjJv3tgV3CDnSOce7StYl6u6p1Y=;
	b=RF4qjyN0sxLAGp8RFKWTZZtQt20XzPC+FaJ1HFAag24ekfBZXv2tHHk+J6bsV0GbvTu/
	 m7xwAxH/V3r0OlWW76Nf+IgOqkkQUGt9VAdF1O8tjjr33cIHbV4OZH3Z8PRLp/jXdNQP1
	 D8wD7bC1BI6qh8amfdzgT0geaJYMJG55R1RlEG8da8tfxq3ckedDFPyzj2vHI1eqOUjo8
	 asJQtcsUAYmPRekM7vayeAUDnLdbOT1WCL3iJv03yDPZ/6RNV/9R5TJSNvpVIH6xLvLya
	 Oa61JkvdIwzOqZfi6Sl9kvB1OdGKdVQi5q3SNCQOdEvrvxye2BcxKpPve+x8sxBC30Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796693425;
	bh=HxSC6fkoOJhC5rvlnjJv3tgV3CDnSOce7StYl6u6p1Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lkra4CiCbED22M4OavbdYvGNK9nJXdFBYha0QNX0pBUmO7K9kUkT4xppXy3PpF4B3
	 0KYglW1kHJBn95ZG09rNg9cp5QTw/fq8ZKuPg8LEsIDp3x0hXyVvjd4gYf0i0rrO+6
	 Q+bfLyHp24a2al/xTZm/aHDj5mXFuBaUtXlqpSuMcDSyigKb5cAfpTIrCmwEHiqsrS
	 jjqf5/s6tp2tYLW5j7EwsBJH11rhRwOMYIsjiQsohdZ1jcHULQtUBiJUP+Cv6Wpo3B
	 1astXa6vzcN33/2TnqmLeQ+N2Ti19Te6n9QdrBp25Jl3wxAZLJdfyZmgQ3dXqVwmOk
	 GrPnVfwcEoOuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1A14C4059E;
	Tue,  8 Dec 2026 01:30:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CAE87325
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 01:30:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD5354059E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 01:30:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lx61dPyKUyS1 for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 01:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C68C404A8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6C68C404A8
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 01:30:21 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id C4EFA2C81DD8;
 Tue, 08 Dec 2026 02:30:19 +0100 (CET)
Message-ID: <97742818-940b-49bc-9b63-47ba24066157@bubu1.eu>
Date: Tue, 8 Dec 2026 02:30:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>, Bernd Kuhls <bernd@kuhls.net>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
References: <20261207213142.355170-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261207213142.355170-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/eudev: bump version to 3.3.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRmlvbmEsCgpPbiAxMi83LzI2IDIyOjMxLCBGaW9uYSBLbHV0ZSB2aWEgYnVpbGRyb290IHdy
b3RlOgo+IENoYW5nZWxvZyBzdW1tYXJ5IFsxXToKPiAqIGFkZCAtLXBpZGZpbGUvLVAgb3B0aW9u
Cj4gKiBjb3JyZWN0IGFuIGVudHJ5IG9mIHRoZSBzb2Z0d2FyZSByYWRpbyBod2RiCj4gCj4gVXNl
IHRoZSBuZXcgLS1waWRmaWxlIG9wdGlvbiBhbmQgLS1kYWVtb24gdG8gc3RhcnQgdWRldmQgZnJv
bSB0aGUgaW5pdAo+IHNjcmlwdC4gVWRldmQgZm9ya3MgYWZ0ZXIgb3BlbmluZyB0aGUgY29udHJv
bCBzb2NrZXQsIHNvIHdlIGRvbid0IG5lZWQKPiB0byBwcm9iZSBpdCBhbnkgbW9yZSBhcyB3YXMg
dGhlIGNhc2Ugd2l0aCAic3RhcnQtc3RvcC1kYWVtb24KPiAtLWJhY2tncm91bmQgLS1tYWtlLXBp
ZGZpbGUiLgo+IAo+IFsxXSBodHRwczovL2dpdGh1Yi5jb20vZXVkZXYtcHJvamVjdC9ldWRldi9i
bG9iL3YzLjMuMi9ORVdTLm1kCj4gCj4gU2lnbmVkLW9mZi1ieTogRmlvbmEgS2x1dGUgPGZpb25h
LmtsdXRlQGdteC5kZT4KPiAtLS0KPiBUaGF0IHdhcyBhIHZlcnkgc2hvcnQgdGltZSBmcm9tIG1l
IG9wZW5pbmcgYSBQUiB0byBhZGQgLS1waWRmaWxlIGFuZAo+IHVwc3RyZWFtIHJlbGVhc2Ugd2l0
aCBpdCwgc28gdGhpcyBzdXBlcnNlZGVzIG15IHByZXZpb3VzIHBhdGNoIHRvCj4gcGF0Y2ggaXQg
aW4gb24gdG9wIG9mIDMuMy4xLiA6LSkKPiAKPiAgIHBhY2thZ2UvZXVkZXYvUzEwdWRldmQgICB8
IDE4ICsrKystLS0tLS0tLS0tLS0tLQo+ICAgcGFja2FnZS9ldWRldi9ldWRldi5oYXNoIHwgIDMg
KystCj4gICBwYWNrYWdlL2V1ZGV2L2V1ZGV2Lm1rICAgfCAgMiArLQo+ICAgMyBmaWxlcyBjaGFu
Z2VkLCA3IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9w
YWNrYWdlL2V1ZGV2L1MxMHVkZXZkIGIvcGFja2FnZS9ldWRldi9TMTB1ZGV2ZAo+IGluZGV4IDRk
YzVlYjM1NjYuLmEzOTJiNGNjOWMgMTAwNjQ0Cj4gLS0tIGEvcGFja2FnZS9ldWRldi9TMTB1ZGV2
ZAo+ICsrKyBiL3BhY2thZ2UvZXVkZXYvUzEwdWRldmQKPiBAQCAtMjAsNyArMjAsNyBAQCBEQUVN
T049InVkZXZkIgo+ICAgUElERklMRT0iL3Zhci9ydW4vJERBRU1PTi5waWQiCj4gICAKPiAgIFNF
VFRMRV9USU1FT1VUPTMwCj4gLVVERVZEX0FSR1M9IiIKPiArVURFVkRfQVJHUz0iLS1kYWVtb24g
LS1waWRmaWxlICRQSURGSUxFIgoKU2hvdWxkbid0IHRoZXNlIGJlIGhhcmRjb2RlZCBpbiB0aGUg
Y2FsbCBiZWxvdywgaW5zdGVhZCBvZiBiZWluZyAKcG90ZW50aWFsbHkgY2xvYmJlcmVkIGJ5IHNv
bWV0aGluZyBpbiAvZXRjL2RlZmF1bHQvdWRldmQ/IChUaGF0IGFsc28gCnNlZW1zIHRvIGJlIHRo
ZSBlc3RhYmxpc2hlZCBwYXR0ZXJuIGluIG90aGVyIGluaXQgc2NyaXB0cyB3ZSBoYXZlKQoKPiAg
IAo+ICAgIyBzaGVsbGNoZWNrIHNvdXJjZT0vZGV2L251bGwKPiAgIFsgLXIgIi9ldGMvZGVmYXVs
dC8kREFFTU9OIiBdICYmIC4gIi9ldGMvZGVmYXVsdC8kREFFTU9OIgo+IEBAIC0yOSw4ICsyOSw3
IEBAIHN0YXJ0KCkgewo+ICAgCXByaW50ZiAiU3RhcnRpbmcgJXM6ICIgIiREQUVNT04iCj4gICAJ
WyAtZSAvcHJvYy9zeXMva2VybmVsL2hvdHBsdWcgXSAmJiBwcmludGYgJ1wwMDBcMDAwXDAwMFww
MDAnID4gL3Byb2Mvc3lzL2tlcm5lbC9ob3RwbHVnCj4gICAJIyBzaGVsbGNoZWNrIGRpc2FibGU9
U0MyMDg2ICMgd2UgbmVlZCB0aGUgd29yZCBzcGxpdHRpbmcKPiAtCXN0YXJ0LXN0b3AtZGFlbW9u
IC0tc3RhcnQgLS1iYWNrZ3JvdW5kIC0tbWFrZS1waWRmaWxlIFwKPiAtCQktLXBpZGZpbGUgIiRQ
SURGSUxFIiAtLWV4ZWMgIi9zYmluLyREQUVNT04iIFwKPiArCXN0YXJ0LXN0b3AtZGFlbW9uIC0t
c3RhcnQgLS1waWRmaWxlICIkUElERklMRSIgLS1leGVjICIvc2Jpbi8kREFFTU9OIiBcCj4gICAJ
CS0tICRVREVWRF9BUkdTCj4gICAJc3RhdHVzPSQ/Cj4gICAJaWYgWyAiJHN0YXR1cyIgLWVxIDAg
XTsgdGhlbgo+IEBAIC0zOSwxNCArMzgsNiBAQCBzdGFydCgpIHsKPiAgIAkJZWNobyAiRkFJTCIK
PiAgIAkJcmV0dXJuICIkc3RhdHVzIgo+ICAgCWZpCj4gLQkjIHN0YXJ0LXN0b3AtZGFlbW9uIHJl
dHVybnMgYmVmb3JlIHVkZXZkIGxpc3RlbnMgdG8ga2VybmVsIGV2ZW50cy4KPiAtCSMgV2FpdCBm
b3IgaXQsIG9yIHRoZSBldmVudHMgdHJpZ2dlcmVkIGJlbG93IG1heSBnZXQgbG9zdC4KPiAtCWk9
MAo+IC0Jd2hpbGUgISB1ZGV2YWRtIGNvbnRyb2wgLS1waW5nIDI+L2Rldi9udWxsOyBkbwo+IC0J
CWk9JCgoaSArIDEpKQo+IC0JCVsgIiRpIiAtbHQgNTAgXSB8fCBicmVhawo+IC0JCXNsZWVwIDAu
MQo+IC0JZG9uZQo+ICAgCXVkZXZhZG0gdHJpZ2dlciAtLXR5cGU9c3Vic3lzdGVtcyAtLWFjdGlv
bj1hZGQKPiAgIAl1ZGV2YWRtIHRyaWdnZXIgLS10eXBlPWRldmljZXMgLS1hY3Rpb249YWRkCj4g
ICAJdWRldmFkbSBzZXR0bGUgLS10aW1lb3V0PSRTRVRUTEVfVElNRU9VVCB8fCBlY2hvICJ1ZGV2
YWRtIHNldHRsZSBmYWlsZWQiCj4gQEAgLTYzLDExICs1NCwxMCBAQCBzdG9wKCkgewo+ICAgCQll
Y2hvICJGQUlMIgo+ICAgCQlyZXR1cm4gIiRzdGF0dXMiCj4gICAJZmkKPiAtCXdoaWxlIHN0YXJ0
LXN0b3AtZGFlbW9uIC0tc3RvcCAtLXRlc3QgLS1xdWlldCAtLXBpZGZpbGUgIiRQSURGSUxFIiBc
Cj4gLQkJLS1leGVjICIvc2Jpbi8kREFFTU9OIjsgZG8KPiArCSMgdWRldmQgZGVsZXRlcyBpdHMg
UElEIGZpbGUgb24gZXhpdCwgd2FpdCBmb3IgaXQgdG8gYmUgZ29uZQo+ICsJd2hpbGUgWyAtZiAi
JFBJREZJTEUiIF07IGRvCgpEbyB5b3UgYWN0dWFsbHkgbmVlZCB0byBjaGFuZ2UgdGhlIHN0b3Ag
cGF0aCBoZXJlPyBPciBhc2tlZCBkaWZmZXJlbnRseTogCmlzbid0IHRoZSBvbGQgdmVyc2lvbiBh
Y3R1YWxseSBzYWZlciBieSB3YWl0aW5nIGZvciB0aGUgcHJvY2VzcyB0byBoYXZlIApkaXNhcHBl
YXJlZCBpbnN0ZWFkIG9mIHRoZSBwaWRmaWxlIHRvIGJlIGdvbmUuIChXaGljaCBzaG91bGQgbm9y
bWFsbHkgCmhhcHBlbiB3aGVuIHRoZSBwcm9jZXNzIGV4aXRzLi4uIGJ1dCBjb3VsZCBpbiB0aGVv
cnkgZmFpbCkuCgooSSBzYXcgbm93IHRoYXQgd2UgaGF2ZSB0aGlzIHBhdHRlcm4gaW4gb3RoZXIg
cGxhY2VzLi4uIHN0aWxsIG5vdCBhIGZhbiAKb2YgcG90ZW50aWFsIGluZmluaXRlIHdhaXRzIGlu
IHRoZSBzaHV0ZG93biBwYXRoIPCfmYgpCgo+ICAgCQlzbGVlcCAwLjEKPiAgIAlkb25lCj4gLQly
bSAtZiAiJFBJREZJTEUiCj4gICAJcmV0dXJuICIkc3RhdHVzIgo+ICAgfQo+ICAgCj4gWy4uLl0K
CkJlc3QsCk1hcmN1cwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0dHBz
Oi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
