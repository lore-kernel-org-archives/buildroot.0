Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E113606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 16:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oSrtUG60
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DACB80805;
	Sun, 27 Dec 2026 16:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uN2Eaz5DPfR4; Sun, 27 Dec 2026 16:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F2F95807E0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798388860;
	b=m0f7DqUW+gt3gghP3caXGIQRmAyibBBMILAF9OrDgBFoN0rdK2Ub/xVpSsQ849/FfnYh
	 cVm/Gn1321owivcaWnXj3uw11bdK7BAT3TB2RSju0SuVGOm+3PkZMGrs49Yx6dVXYCG5j
	 5ujcD3Aifyd9k8wSUtT9TssORU7lMCNqpN44UvGBy0qMdGJ8FB7U6AO73Ri5qv1EKRZli
	 ugUqrrDxHQbVXsUf26JhlQkuk6TdOo9GKJd9/6BBkpATpz1/RdsSKtHdYU+AvIGY+jt8x
	 LZ+vevBn1KxgeRJp1LojPgbfIbOQT+oVXTpA0tXqcd7CQSojmeoNJGOcaTuL3hIoMng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:In-Reply-To:References:User-Agent:Date:Message-ID:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+PudhKxyXy076kWzk/Azfofv1degc9ZO4O+HRzgr53A=;
	b=B0u+WP++NLbnreN8e1k01zwo6ozZoT/g5dbUKQ5/dMulmX71G1TtEJebbeyYsY2zU3wm
	 3XnYn1A7APd8N7q8st7azpsz6fkXnzKe0x+8DJn+k1UftImuezEHqk7HIquJSkaadmYvh
	 87ORGD6wnRlDddxBDVZOV3dvJVmwupywPVhb9ux3KzaigV+ZE91Qe6Ui0N84na3RufW6s
	 /7NiplACJEZEtfsJMYSf6CGyZLeUHgZoLQcUJNo4sOmJ1o45LvDaGU4suPSdeX6w44DhX
	 v8rvWia7MOZOk1d302HWz2+Pgr9/5GyRpOHIz1rdZImBrdoVmw0JkO32sMI0lq3kwHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798388860;
	bh=+PudhKxyXy076kWzk/Azfofv1degc9ZO4O+HRzgr53A=;
	h=To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=oSrtUG60WMgMtQqqyDoKktWkYfu8RNzb+QYAj81WM8lgbQ3w9QtY+DwqVZq9cTMBU
	 IKxwvSlkCJ/XYNUahOGeIOlhkzt2zXix89TN6QwWfav1chbUk1qE5gJrH5pMEGIo9L
	 moNfk3rBAwU+oMbg2ZRtsh24ep/o/pPft9uheWD5b6trx1Nry4SMQPNbwsmb1kEYH5
	 ousNFitZyq9Li/FevGbgrkjKXSSQtjfms1QV7Fk3/5Oe4lX2yG+XBjP7LFX+lDuqTt
	 EMlqCxWHPOu8dSp30rulScIqqZLnN3LbdN6/q3dlKAOeyeruFabHFmWukRTZcriTdE
	 SIFEM/46UbrjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2F95807E0;
	Sun, 27 Dec 2026 16:27:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EDFE9D1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:27:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D30C740497
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqjnkD-vPb9F for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 16:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E9DA940312
Received-SPF: Permerror (mailfrom) identity=mailfrom; client-ip=84.110.109.230;
 helo=mail.tkos.co.il; envelope-from=baruch@tkos.co.il; receiver=<UNKNOWN> 
Received: from mail.tkos.co.il (mail.tkos.co.il [84.110.109.230])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E9DA940312
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 16:27:36 +0000 (UTC)
Received: from localhost (unknown [10.0.8.2])
 by mail.tkos.co.il (Postfix) with ESMTP id A6D104400C6;
 Sun, 27 Dec 2026 18:26:46 +0200 (IST)
To: Alexis =?utf-8?Q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <20261227-dropbear_build_failure-v1-1-f659ea83d918@bootlin.com>
 ("Alexis =?utf-8?Q?Lothor=C3=A9=22's?= message of "Sun, 27 Dec 2026
 17:18:28 +0100")
References: <20261227-dropbear_build_failure-v1-1-f659ea83d918@bootlin.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Sun, 27 Dec 2026 18:27:33 +0200
Message-ID: <87pkum664q.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2025.02.x] package/dropbear: drop custom
 patch
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Baruch Siach via buildroot <buildroot@buildroot.org>
Reply-To: Baruch Siach <baruch@tkos.co.il>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	T_SPF_PERMERROR autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxleGlzLAoKT24gU3VuLCBEZWMgMjcgMjAyNiwgQWxleGlzIExvdGhvcsOpIHdyb3RlOgo+
IGRyb3BiZWFyIGJ1aWxkIGN1cnJlbnRseSBmYWlscyBvbiB0aGUgZm9sbG93aW5nIGVycm9yIG9u
IGJyYW5jaAo+IDIwMjUuMDIueDoKPgo+ICAgc3JjL3NjcC5jOjExMzoxMzogZXJyb3I6IHN0YXRp
YyBkZWNsYXJhdGlvbiBvZiDigJhjbGVhbnRleHTigJkgZm9sbG93cyBub24tc3RhdGljIGRlY2xh
cmF0aW9uCj4gICAgIDExMyB8IHN0YXRpYyB2b2lkIGNsZWFudGV4dChjaGFyKiBkaXJ0eXRleHQs
IGludCBhbGxvd193aGl0ZXNwYWNlKSB7Cj4gICAgICAgICB8ICAgICAgICAgICAgIF5+fn5+fn5+
fgo+ICAgSW4gZmlsZSBpbmNsdWRlZCBmcm9tIHNyYy9zY3AuYzo4NDoKPiAgIHNyYy9kYnV0aWwu
aDo4MDo2OiBub3RlOiBwcmV2aW91cyBkZWNsYXJhdGlvbiBvZiDigJhjbGVhbnRleHTigJkgd2l0
aCB0eXBlIOKAmHZvaWQoY2hhciAqLCBpbnQp4oCZCj4gICAgICA4MCB8IHZvaWQgY2xlYW50ZXh0
KGNoYXIqIGRpcnR5dGV4dCwgaW50IGFsbG93X3doaXRlc3BhY2UpOwo+ICAgICAgICAgfCAgICAg
IF5+fn5+fn5+fgo+ICAgbWFrZVsyXTogKioqIFtNYWtlZmlsZToxNjI6IG9iai9zY3Aub10gRXJy
b3IgMQo+ICAgbWFrZVsxXTogKioqIFtwYWNrYWdlL3BrZy1nZW5lcmljLm1rOjI3MzogL2hvbWUv
YWxleGlzL3NyYy9idWlsZHJvb3QvZHJvcGJlYXIvYnVpbGQvZHJvcGJlYXItMjAyNi45NS8uc3Rh
bXBfYnVpbHRdIEVycm9yIDIKPiAgIG1ha2U6ICoqKiBbTWFrZWZpbGU6ODM6IF9hbGxdIEVycm9y
IDIKPgo+IFRoZSBidWlsZCBmYWlsdXJlIGNhbiBiZSByZXByb2R1Y2VkIHdpdGggdGhlIGZvbGxv
d2luZyBkZWZjb25maWc6Cj4KPiAgIEJSMl9hYXJjaDY0PXkKPiAgIEJSMl9UT09MQ0hBSU5fRVhU
RVJOQUw9eQo+ICAgQlIyX1BBQ0tBR0VfRFJPUEJFQVI9eQo+Cj4gVGhlIGVycm9yIGlzIGR1ZSB0
byBjbGVhbnRleHQgYmVpbmcgYm90aCBkZWNsYXJlZCBpbiB0aGUgZGJ1dGlscyBoZWFkZXIKPiAo
d2l0aG91dCBzdGF0aWMpIEFORCBiZWluZyBpbXBsZW1lbnRlZCBpbiB2YXJpb3VzIHBsYWNlcyBh
cyBhIHN0YXRpYwo+IGZ1bmN0aW9uLCBlc3BlY2lhbGx5IGluIHNjcC5jIHdoaWNoIGluY2x1ZGVz
IGRidXRpbHMuaC4gVGhlIGlzc3VlIGlzIG5vdAo+IHJlcHJvZHVjaWJsZSB3aXRoIHRoZSB1cHN0
cmVhbSBwcm9qZWN0IHRob3VnaDogdGhpcyBpbmNsdWRlIGlzIG9ubHkKPiBwcmVzZW50IGluIGJ1
aWxkcm9vdCBkdWUgdG8gdGhlIGN1c3RvbSBwYXRjaCBicm91Z2h0IGJ5IGNvbW1pdAo+IDg5ZDYw
NjIwZTQxMyAoInBhY2thZ2UvZHJvcGJlYXI6IHNlY3VyaXR5IGJ1bXAgdmVyc2lvbiB0byAyMDI2
LjkzIikuIFRoZQo+IGN1c3RvbSBwYXRjaCBpcyBhbHJlYWR5IGRyb3BwZWQgb24gbWFzdGVyIGJ5
IGNvbW1pdCA4Y2RhNTViMjIzNzEKPiAoInBhY2thZ2UvZHJvcGJlYXI6IGJ1bXAgdmVyc2lvbiB0
byAyMDI2Ljk0IiksIGJ1dCBpdCBoYXMgbm90IGJlZW4KPiBiYWNrcG9ydGVkIHRvIDIwMjUuMDIu
eCAoZHJvcGJlYXIgaGFzIGJlZW4gYnVtcGVkIGRpcmVjdGx5IHRvIDIwMjYuOTUgb24KPiB0aGUg
TFRTIGJyYW5jaCwgYW5kIHNvIG1pc3NlZCB0aGUgY3VzdG9tIHBhdGNoIGRyb3ApLgo+Cj4gRHJv
cCB0aGUgbm93LXVubmVlZGVkIHBhdGNoIHRvIGZpeCB0aGUgYnVpbGQgZmFpbHVyZS4KPgo+IFNp
Z25lZC1vZmYtYnk6IEFsZXhpcyBMb3Rob3LDqSA8YWxleGlzLmxvdGhvcmVAYm9vdGxpbi5jb20+
CgpSZXZpZXdlZC1ieTogQmFydWNoIFNpYWNoIDxiYXJ1Y2hAdGtvcy5jby5pbD4KClRoYW5rcywK
YmFydWNoCgo+IC0tLQo+ICAuLi4vMDAwMS1zY3AtZml4LWJ1aWxkLXdpdGgtZ2NjLTE0LngucGF0
Y2ggICAgICAgICB8IDQwIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQs
IDQwIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3BhY2thZ2UvZHJvcGJlYXIvMDAwMS1z
Y3AtZml4LWJ1aWxkLXdpdGgtZ2NjLTE0LngucGF0Y2ggYi9wYWNrYWdlL2Ryb3BiZWFyLzAwMDEt
c2NwLWZpeC1idWlsZC13aXRoLWdjYy0xNC54LnBhdGNoCj4gZGVsZXRlZCBmaWxlIG1vZGUgMTAw
NjQ0Cj4gaW5kZXggMGMyYjVjYmRiNTBmLi4wMDAwMDAwMDAwMDAKPiAtLS0gYS9wYWNrYWdlL2Ry
b3BiZWFyLzAwMDEtc2NwLWZpeC1idWlsZC13aXRoLWdjYy0xNC54LnBhdGNoCj4gKysrIC9kZXYv
bnVsbAo+IEBAIC0xLDQwICswLDAgQEAKPiAtRnJvbSAwYzY3MzcyMjU3NTc1ZjZlYzU5MzY0YWJh
NWNhNTc5YzEyNmI3Njc4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IC1Gcm9tOiBWb3hlbCA8
dm94ZWxAYW5kcmVldi5tc2sucnU+Cj4gLURhdGU6IFR1ZSwgMjEgSnVsIDIwMjYgMTk6Mjg6MDAg
KzAyMDAKPiAtU3ViamVjdDogW1BBVENIXSBzY3A6IGZpeCBidWlsZCB3aXRoIGdjYyA+PSAxNC54
Cj4gLU1JTUUtVmVyc2lvbjogMS4wCj4gLUNvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNl
dD1VVEYtOAo+IC1Db250ZW50LVRyYW5zZmVyLUVuY29kaW5nOiA4Yml0Cj4gLQo+IC1GaXhlcyBi
dWlsZCBlcnJvcnMgc2VlbiB3aXRoIGdjYyAxNC54Ogo+IC0KPiAtc3JjL3NjcC5jOiBJbiBmdW5j
dGlvbiDigJhzaW5r4oCZOgo+IC1zcmMvc2NwLmM6MTIxNDozMjogZXJyb3I6IGltcGxpY2l0IGRl
Y2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmGFzY2lpX2lzZGlnaXTigJkKPiAtIFstV2ltcGxpY2l0
LWZ1bmN0aW9uLWRlY2xhcmF0aW9uXQo+IC0KPiAtc3JjL3NjcC5jOiBJbiBmdW5jdGlvbiDigJhv
a25hbWXigJk6Cj4gLXNyYy9zY3AuYzoxNTAxOjIyOiBlcnJvcjogaW1wbGljaXQgZGVjbGFyYXRp
b24gb2YgZnVuY3Rpb24g4oCYYXNjaWlfaXNhbHBoYeKAmQo+IC0gWy1XaW1wbGljaXQtZnVuY3Rp
b24tZGVjbGFyYXRpb25dCj4gLQo+IC1VcHN0cmVhbTogaHR0cHM6Ly9naXRodWIuY29tL21rai9k
cm9wYmVhci9wdWxsLzQ3NAo+IC0KPiAtU2lnbmVkLW9mZi1ieTogQmVybmQgS3VobHMgPGJlcm5k
QGt1aGxzLm5ldD4KPiAtLS0tCj4gLSBzcmMvc2NwLmMgfCAxICsKPiAtIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKQo+IC0KPiAtZGlmZiAtLWdpdCBhL3NyYy9zY3AuYyBiL3NyYy9zY3Au
Ywo+IC1pbmRleCBkNzI2NmZkZC4uNjMzYjRkYmEgMTAwNjQ0Cj4gLS0tLSBhL3NyYy9zY3AuYwo+
IC0rKysgYi9zcmMvc2NwLmMKPiAtQEAgLTgxLDYgKzgxLDcgQEAKPiAtICNpbmNsdWRlICJjb21w
YXQuaCIKPiAtICNpbmNsdWRlICJzY3BtaXNjLmgiCj4gLSAjaW5jbHVkZSAicHJvZ3Jlc3NtZXRl
ci5oIgo+IC0rI2luY2x1ZGUgImRidXRpbC5oIgo+IC0gCj4gLSB2b2lkIGJ3bGltaXQoaW50KTsK
PiAtIAo+IC0tLSAKPiAtMi40Ny4zCj4gLQo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IDBiNDI2ZGZj
MTA4ODYwZGRjYzRiMjQxYTg5MWY2ZmM4Y2M1NzRiZDUKPiBjaGFuZ2UtaWQ6IDIwMjYxMjI3LWRy
b3BiZWFyX2J1aWxkX2ZhaWx1cmUtZTY0NDllNDE2MmFhCj4KPiBCZXN0IHJlZ2FyZHMsCgotLSAK
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB+LiAu
fiAgIFRrIE9wZW4gU3lzdGVtcwo9fS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLW9vTy0tVS0tT29vLS0tLS0tLS0tLS0tez0KICAgLSBiYXJ1Y2hAdGtvcy5j
by5pbCAtIHRlbDogKzk3Mi41Mi4zNjguNDY1NiwgaHR0cDovL3d3dy50a29zLmNvLmlsIC0KX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1h
aWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9v
dC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
