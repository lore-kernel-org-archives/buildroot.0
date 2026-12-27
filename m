Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41EEA606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AX8jzBrG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CCE04057A;
	Sun, 27 Dec 2026 18:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2CrHc4WU1HDv; Sun, 27 Dec 2026 18:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 154EA4057D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798394885;
	b=sixlW1mWHsK+uBQ0d6AfEpnbSkaAkWLzGS2WP0RROpbv75kvnTB3XOEyTZaO4fBNKq5D
	 bNGrEDVT2aw30ds5MLNw8VtdouBN4Y6E1nu4zkMuTPBAACCIiADjWcX44ImHNs2J+3Cq2
	 +c4HaLSdNtj6TrkeHgGo2kAOlagAYbIZM/FMizd/4md7Rb+cQ3Bs2+Mps1VYHH8zz/41d
	 JIJAoZ0MpxEpz4YwxV2omOtqydL1G2fTQn+8zOzE3FK/dKy2TjG3ow9HdMbz8d9w9JvHy
	 20bCsP16CCbjoMadXdvFCiYASy/AmUW86QboFoBbAeBk8R0Q1t3uLrsVVNiQvqQIs2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798394885;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:In-Reply-To:References:User-Agent:Date:Message-ID:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=By1OrMnCKTpBL/2v6UEDBtNzx6z9EKobv7DQod7Q9Vo=;
	b=NVlm6E412mQgzirYktWuExF44qW5O9TrLbAFrq5Avutn1g6X+j/7af5VrXcXOodamlhY
	 ZGEf8q43ho1guRIuqc3C+uexk56L6DeEvkUhggcaICW5E8ehDp5yi6bQclCQRvNBpXBHT
	 X4t/QTyNuQlJ/t4PJI+jMvUzO5s3gyuVPeybSu5Mk8pFLYVB4W2kfKXpFnrbT0qhHZZkz
	 5cyqXvTxl06G8oaOqu7vz8pBo51vd+GFl+1EKatmexakpX2OALP7ku27sbTT5UZ2kGKLH
	 OBT8A/sJ6SCGqvpl4q2IPm00Rl42Mf5pFlUY4rKsoLuXzV+mClYJC3oTZV6FIk8OL0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798394885;
	bh=By1OrMnCKTpBL/2v6UEDBtNzx6z9EKobv7DQod7Q9Vo=;
	h=To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AX8jzBrGYp/NBtraTBT8QPIRPdPfEF0gutRWnQgGnCly5l/pM6FEb4MfOsp6Tw3Bh
	 9YrJGazKzjdkYHwnRCQbOk/GWjaSUt9QSkBuY5y1co5z5CdGhqEslqWyIJD9rML3M8
	 o8EaC+W1sgPn+LX3kPk5gk2F+vOF1+EEwYzOLE0MgTrZdowa13CMeOhz4DnlPxx4lH
	 7gT8Ll4q6w7Yxm0KFQ/Y/dvV5kSqqRmiClmtogHFL5AfjBDk9MsgkJ+5i4CxMFOC7a
	 vmcN3SExo8RsEIh19NGyg1VAblEd2sa35tR8pQgsM6CuremtnWjVvwU4jgzs5Hz+C8
	 yj/zfQ/6axcuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 154EA4057D;
	Sun, 27 Dec 2026 18:08:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD07A2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:08:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AA54F4009B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DmPwCC7yn9Ga for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:08:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0D87F4007B
Received-SPF: Permerror (mailfrom) identity=mailfrom; client-ip=84.110.109.230;
 helo=mail.tkos.co.il; envelope-from=baruch@tkos.co.il; receiver=<UNKNOWN> 
Received: from mail.tkos.co.il (mail.tkos.co.il [84.110.109.230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0D87F4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:08:01 +0000 (UTC)
Received: from localhost (unknown [10.0.8.2])
 by mail.tkos.co.il (Postfix) with ESMTP id 53EA14400C6;
 Sun, 27 Dec 2026 20:07:12 +0200 (IST)
To: Alexis =?utf-8?Q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <87pkum664q.fsf@tarshish> (Baruch Siach's message of "Sun, 27 Dec
 2026 18:27:33 +0200")
References: <20261227-dropbear_build_failure-v1-1-f659ea83d918@bootlin.com>
 <87pkum664q.fsf@tarshish>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Sun, 27 Dec 2026 20:07:58 +0200
Message-ID: <87jyku61hd.fsf@tarshish>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWxleGlzLAoKT24gU3VuLCBEZWMgMjcgMjAyNiwgQmFydWNoIFNpYWNoIHdyb3RlOgo+IE9u
IFN1biwgRGVjIDI3IDIwMjYsIEFsZXhpcyBMb3Rob3LDqSB3cm90ZToKPj4gZHJvcGJlYXIgYnVp
bGQgY3VycmVudGx5IGZhaWxzIG9uIHRoZSBmb2xsb3dpbmcgZXJyb3Igb24gYnJhbmNoCj4+IDIw
MjUuMDIueDoKPj4KPj4gICBzcmMvc2NwLmM6MTEzOjEzOiBlcnJvcjogc3RhdGljIGRlY2xhcmF0
aW9uIG9mIOKAmGNsZWFudGV4dOKAmSBmb2xsb3dzIG5vbi1zdGF0aWMgZGVjbGFyYXRpb24KPj4g
ICAgIDExMyB8IHN0YXRpYyB2b2lkIGNsZWFudGV4dChjaGFyKiBkaXJ0eXRleHQsIGludCBhbGxv
d193aGl0ZXNwYWNlKSB7Cj4+ICAgICAgICAgfCAgICAgICAgICAgICBefn5+fn5+fn4KPj4gICBJ
biBmaWxlIGluY2x1ZGVkIGZyb20gc3JjL3NjcC5jOjg0Ogo+PiAgIHNyYy9kYnV0aWwuaDo4MDo2
OiBub3RlOiBwcmV2aW91cyBkZWNsYXJhdGlvbiBvZiDigJhjbGVhbnRleHTigJkgd2l0aCB0eXBl
IOKAmHZvaWQoY2hhciAqLCBpbnQp4oCZCj4+ICAgICAgODAgfCB2b2lkIGNsZWFudGV4dChjaGFy
KiBkaXJ0eXRleHQsIGludCBhbGxvd193aGl0ZXNwYWNlKTsKPj4gICAgICAgICB8ICAgICAgXn5+
fn5+fn5+Cj4+ICAgbWFrZVsyXTogKioqIFtNYWtlZmlsZToxNjI6IG9iai9zY3Aub10gRXJyb3Ig
MQo+PiAgIG1ha2VbMV06ICoqKiBbcGFja2FnZS9wa2ctZ2VuZXJpYy5tazoyNzM6Cj4+IC9ob21l
L2FsZXhpcy9zcmMvYnVpbGRyb290L2Ryb3BiZWFyL2J1aWxkL2Ryb3BiZWFyLTIwMjYuOTUvLnN0
YW1wX2J1aWx0XQo+PiBFcnJvciAyCj4+ICAgbWFrZTogKioqIFtNYWtlZmlsZTo4MzogX2FsbF0g
RXJyb3IgMgo+Pgo+PiBUaGUgYnVpbGQgZmFpbHVyZSBjYW4gYmUgcmVwcm9kdWNlZCB3aXRoIHRo
ZSBmb2xsb3dpbmcgZGVmY29uZmlnOgo+Pgo+PiAgIEJSMl9hYXJjaDY0PXkKPj4gICBCUjJfVE9P
TENIQUlOX0VYVEVSTkFMPXkKPj4gICBCUjJfUEFDS0FHRV9EUk9QQkVBUj15Cj4+Cj4+IFRoZSBl
cnJvciBpcyBkdWUgdG8gY2xlYW50ZXh0IGJlaW5nIGJvdGggZGVjbGFyZWQgaW4gdGhlIGRidXRp
bHMgaGVhZGVyCj4+ICh3aXRob3V0IHN0YXRpYykgQU5EIGJlaW5nIGltcGxlbWVudGVkIGluIHZh
cmlvdXMgcGxhY2VzIGFzIGEgc3RhdGljCj4+IGZ1bmN0aW9uLCBlc3BlY2lhbGx5IGluIHNjcC5j
IHdoaWNoIGluY2x1ZGVzIGRidXRpbHMuaC4gVGhlIGlzc3VlIGlzIG5vdAo+PiByZXByb2R1Y2li
bGUgd2l0aCB0aGUgdXBzdHJlYW0gcHJvamVjdCB0aG91Z2g6IHRoaXMgaW5jbHVkZSBpcyBvbmx5
Cj4+IHByZXNlbnQgaW4gYnVpbGRyb290IGR1ZSB0byB0aGUgY3VzdG9tIHBhdGNoIGJyb3VnaHQg
YnkgY29tbWl0Cj4+IDg5ZDYwNjIwZTQxMyAoInBhY2thZ2UvZHJvcGJlYXI6IHNlY3VyaXR5IGJ1
bXAgdmVyc2lvbiB0byAyMDI2LjkzIikuIFRoZQo+PiBjdXN0b20gcGF0Y2ggaXMgYWxyZWFkeSBk
cm9wcGVkIG9uIG1hc3RlciBieSBjb21taXQgOGNkYTU1YjIyMzcxCj4+ICgicGFja2FnZS9kcm9w
YmVhcjogYnVtcCB2ZXJzaW9uIHRvIDIwMjYuOTQiKSwgYnV0IGl0IGhhcyBub3QgYmVlbgo+PiBi
YWNrcG9ydGVkIHRvIDIwMjUuMDIueCAoZHJvcGJlYXIgaGFzIGJlZW4gYnVtcGVkIGRpcmVjdGx5
IHRvIDIwMjYuOTUgb24KPj4gdGhlIExUUyBicmFuY2gsIGFuZCBzbyBtaXNzZWQgdGhlIGN1c3Rv
bSBwYXRjaCBkcm9wKS4KPj4KPj4gRHJvcCB0aGUgbm93LXVubmVlZGVkIHBhdGNoIHRvIGZpeCB0
aGUgYnVpbGQgZmFpbHVyZS4KPj4KPj4gU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxh
bGV4aXMubG90aG9yZUBib290bGluLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBCYXJ1Y2ggU2lhY2gg
PGJhcnVjaEB0a29zLmNvLmlsPgoKT25lIG1vcmUgdGhpbmc6CgpGaXhlczoKaHR0cHM6Ly9hdXRv
YnVpbGQuYnVpbGRyb290Lm9yZy9yZXN1bHRzL2RiNGRjZTY2MGE2ZGU0M2QyOWY3YzE1ZmUxN2E3
MTlhYzQwOGVhZDAKCmJhcnVjaAoKPj4gLS0tCj4+ICAuLi4vMDAwMS1zY3AtZml4LWJ1aWxkLXdp
dGgtZ2NjLTE0LngucGF0Y2ggICAgICAgICB8IDQwIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPj4g
IDEgZmlsZSBjaGFuZ2VkLCA0MCBkZWxldGlvbnMoLSkKPj4KPj4gZGlmZiAtLWdpdCBhL3BhY2th
Z2UvZHJvcGJlYXIvMDAwMS1zY3AtZml4LWJ1aWxkLXdpdGgtZ2NjLTE0LngucGF0Y2gKPj4gYi9w
YWNrYWdlL2Ryb3BiZWFyLzAwMDEtc2NwLWZpeC1idWlsZC13aXRoLWdjYy0xNC54LnBhdGNoCj4+
IGRlbGV0ZWQgZmlsZSBtb2RlIDEwMDY0NAo+PiBpbmRleCAwYzJiNWNiZGI1MGYuLjAwMDAwMDAw
MDAwMAo+PiAtLS0gYS9wYWNrYWdlL2Ryb3BiZWFyLzAwMDEtc2NwLWZpeC1idWlsZC13aXRoLWdj
Yy0xNC54LnBhdGNoCj4+ICsrKyAvZGV2L251bGwKPj4gQEAgLTEsNDAgKzAsMCBAQAo+PiAtRnJv
bSAwYzY3MzcyMjU3NTc1ZjZlYzU5MzY0YWJhNWNhNTc5YzEyNmI3Njc4IE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQo+PiAtRnJvbTogVm94ZWwgPHZveGVsQGFuZHJlZXYubXNrLnJ1Pgo+PiAtRGF0
ZTogVHVlLCAyMSBKdWwgMjAyNiAxOToyODowMCArMDIwMAo+PiAtU3ViamVjdDogW1BBVENIXSBz
Y3A6IGZpeCBidWlsZCB3aXRoIGdjYyA+PSAxNC54Cj4+IC1NSU1FLVZlcnNpb246IDEuMAo+PiAt
Q29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04Cj4+IC1Db250ZW50LVRyYW5z
ZmVyLUVuY29kaW5nOiA4Yml0Cj4+IC0KPj4gLUZpeGVzIGJ1aWxkIGVycm9ycyBzZWVuIHdpdGgg
Z2NjIDE0Lng6Cj4+IC0KPj4gLXNyYy9zY3AuYzogSW4gZnVuY3Rpb24g4oCYc2lua+KAmToKPj4g
LXNyYy9zY3AuYzoxMjE0OjMyOiBlcnJvcjogaW1wbGljaXQgZGVjbGFyYXRpb24gb2YgZnVuY3Rp
b24g4oCYYXNjaWlfaXNkaWdpdOKAmQo+PiAtIFstV2ltcGxpY2l0LWZ1bmN0aW9uLWRlY2xhcmF0
aW9uXQo+PiAtCj4+IC1zcmMvc2NwLmM6IEluIGZ1bmN0aW9uIOKAmG9rbmFtZeKAmToKPj4gLXNy
Yy9zY3AuYzoxNTAxOjIyOiBlcnJvcjogaW1wbGljaXQgZGVjbGFyYXRpb24gb2YgZnVuY3Rpb24g
4oCYYXNjaWlfaXNhbHBoYeKAmQo+PiAtIFstV2ltcGxpY2l0LWZ1bmN0aW9uLWRlY2xhcmF0aW9u
XQo+PiAtCj4+IC1VcHN0cmVhbTogaHR0cHM6Ly9naXRodWIuY29tL21rai9kcm9wYmVhci9wdWxs
LzQ3NAo+PiAtCj4+IC1TaWduZWQtb2ZmLWJ5OiBCZXJuZCBLdWhscyA8YmVybmRAa3VobHMubmV0
Pgo+PiAtLS0tCj4+IC0gc3JjL3NjcC5jIHwgMSArCj4+IC0gMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspCj4+IC0KPj4gLWRpZmYgLS1naXQgYS9zcmMvc2NwLmMgYi9zcmMvc2NwLmMKPj4g
LWluZGV4IGQ3MjY2ZmRkLi42MzNiNGRiYSAxMDA2NDQKPj4gLS0tLSBhL3NyYy9zY3AuYwo+PiAt
KysrIGIvc3JjL3NjcC5jCj4+IC1AQCAtODEsNiArODEsNyBAQAo+PiAtICNpbmNsdWRlICJjb21w
YXQuaCIKPj4gLSAjaW5jbHVkZSAic2NwbWlzYy5oIgo+PiAtICNpbmNsdWRlICJwcm9ncmVzc21l
dGVyLmgiCj4+IC0rI2luY2x1ZGUgImRidXRpbC5oIgo+PiAtIAo+PiAtIHZvaWQgYndsaW1pdChp
bnQpOwo+PiAtIAo+PiAtLS0gCj4+IC0yLjQ3LjMKPj4gLQo+Pgo+PiAtLS0KPj4gYmFzZS1jb21t
aXQ6IDBiNDI2ZGZjMTA4ODYwZGRjYzRiMjQxYTg5MWY2ZmM4Y2M1NzRiZDUKPj4gY2hhbmdlLWlk
OiAyMDI2MTIyNy1kcm9wYmVhcl9idWlsZF9mYWlsdXJlLWU2NDQ5ZTQxNjJhYQo+Pgo+PiBCZXN0
IHJlZ2FyZHMsCgotLSAKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB+LiAufiAgIFRrIE9wZW4gU3lzdGVtcwo9fS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLW9vTy0tVS0tT29vLS0tLS0tLS0tLS0tez0KICAg
LSBiYXJ1Y2hAdGtvcy5jby5pbCAtIHRlbDogKzk3Mi41Mi4zNjguNDY1NiwgaHR0cDovL3d3dy50
a29zLmNvLmlsIC0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczov
L2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
