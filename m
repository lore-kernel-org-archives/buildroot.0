Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838DD606A692
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 11:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hlGCJbqe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5AA4C60600;
	Mon, 14 Dec 2026 11:29:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g4S43n_vSGby; Mon, 14 Dec 2026 11:29:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 587FD606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797247749;
	b=VMRkemtMlQExM9L+YLOxdg8SJ4aqE7Ey+3WynPqun0ulCdzAGBsvc+91KDuSGxGloITF
	 hqz4sri13j6PGdoKAwfkyDi14tpL1C1IuWjlKIzyDznFDEqzEDSpBIzMathd9XPN8gvmv
	 sCMA3U9G4Z2cl6L+Mho2nZVLdgNdLTAlGwgE2WuC1N0Y1CYvFMh9qmkw8TG+irFmfrD8K
	 9DVhM6rTKQ6qBMSRcCVAvVPc/rnBDSrDv2/z5xO+yFR/pZ1OzL97VQZim5XnkhoHE9U/J
	 zJtKcBse31IK4TRuxBTjl7vLH8x4qBqqeHzPe4Te3IgK5PDsdB/mDPi/Zn3uH0DqKew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9CPq8IvZZkoWJTAQ6WpBBbtOBYln2mihK23EVMy/v2Q=;
	b=dJv3/VnsAy9Tj5163geij9jcH3Cu1VkWHoxZRdonwtpJXleiMqsDhhdkAQhdcknQ5fgm
	 OrjcrhMYx1OjQwmmNlZ3JcLQAkzMTbOA6XwAkaS1iRqhnj5QEJ4WetMnMLyclUhdAUrLs
	 EnO6rxtC64nW2CKKkpc1Oe33TyRW9uG+BeInlS6rAmnLrwJhH/8F0P74VPVXfwpT44heV
	 piZQk7UVB4BbvHodVaBjt46kFPyfAYi0S/qYBNgpsy5nj3hGjTevnQoOQtRhVWGviZuKZ
	 Qdf6gWVvn3B9yf+xZFFPGEL5eg3cNCQzGg6dF68TKF8pALuG/6rmuf53/C2SqKgL+hA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797247749;
	bh=9CPq8IvZZkoWJTAQ6WpBBbtOBYln2mihK23EVMy/v2Q=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=hlGCJbqeiNF0ue4+3L0mmVMTXxwJQMRxy753vQYU4jAOD8mHzWyK/6wEterFnds1n
	 uaJdTR7GO8r0rxVYp3KaWQNOhnyNP1ZDvLqss4Oxaj6VHOTYPMpa/hldBsG9byK5hV
	 r7D6fUw6Oe5WYbJ+vab7/PzznlGhurog3+vcNBhrkjeDPdfXm6bRkXUPz/skNtDtoo
	 0g48GXmKO2cw8HSRJnn+Hg/FvNtipYNF5nIeT1V7JS95dfQ7ZB4jLz8hP8PDfD5mY1
	 VI+bgpjuul8/fshxMZse+BlOF5rsJoZOK1qH/q+XhIFXx4MCjg/aF+a3arXM7A5R3s
	 UvNwfDSbfRKWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 587FD606DB;
	Mon, 14 Dec 2026 11:29:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D917111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:29:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0B813606DB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:29:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KxsYTbuYBc5p for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 11:29:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E548860600
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E548860600
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 11:29:06 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so1953479f8f.3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 03:29:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247744; x=1797852544;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sDfZHwlVR8te/pYlPeF/zdr/GIZlcE6qUmX5AgCidVM=;
 b=kcd7LEeIJJQkh/6UP46d8/s9Ol27vlsXeDfM5mk8aovZOH4HhmXwnfAVJZmJR9IEfe
 LMN+IixDYw62UxRult9We3H2WsUlQNpIEighSxQTCSI/DqOhDFbXdMkzsC3/GkuKt/Gp
 /k/NNXYnDiXJgBlIEYGgNM/enC0/a0kPrF+QbWsXfgd1cn7Hk8MExvR1EoZlHWi387ik
 jbye3YPPBzcMEu+pgKuJG58HIpvhaNsCy8fY8vj8ooSe251MXaihvtj46/nhwmHD8/Bd
 FlkRX8Pe/1wINkoGNPXZr6s2NgOpuNlGwxxTbgdgG+cb0AzEgcFHv6nXjEeIXdx/ZYa2
 w9Kw==
X-Gm-Message-State: AB4q+uEwsgT7BRoYieNgKmEO3hIpYfmg/+TdLX0JkZi+D5Wcnn75BY5l
 5QZQdrbU/l8FWymFp2ls1KBwelvlEtkaV3GSdEMabvHY9w/9lCAAuCGXrUtiKdjyf5SD2EUv8t0
 yEuObiBvxna2R
X-Gm-Gg: AZFdTZetqx/qYPgW3QGNBxAMfi/TmtGv5ddz+XOH/8vBI8wBzSNPomJCsSZ4lJi09Fi
 c/CPvgYS1rTdyeqLmzeHRvVM027p7ElUdW3CD5EGkrtHxVe2Ln9xPuE9fgMk8e3QChd3j7FuaMV
 FgLO8U3cgWjgQLIGhWbx9APUiXM1022L5sOT0S75wpctSjwg47lExzqK4n/z70yo+P6Ttvwxfqk
 qchkfxlx9m1PA3APNHzczAEDreP/ZdXQOn7NMAGOfxoTFhP0JPjP0uE0AHOhWml5m67Kynf5MfU
 x+FLM4qUBC3je9Z2T9wyMZb7UZDUskPQURZepKNAdAZ9xBURBt3mNahOYa4kz0fM8dXoihKRz3c
 GvOtKoLwKdPWskxBA2wZlPFk7ZGakvlVN2iBOEBM3fH5EZ8JrjbtbM+lbPwxzJwcaDr0Fj1BB6m
 PvCCJwc8dIvWjgqC8l5oxaKgrFblOyvYbgg+j/rGdXyHrReuoMzugIfZaSGUTiwn5vf84ciKzxw
 hUFdgIfN13jdQFi0PWFNZfWqjCq3rzDPkTZHdUOoStAoFkALRG58KJ8aYIfISvROcSlUAxWFv+4
 61U1WUGhMiZduXaMH9rNJryzSWCr3xi4UZpX+a4XVSe3JOEFk5fC
X-Received: by 2002:a5d:5c05:0:b0:4e7:365e:2819 with SMTP id
 ffacd0b85a97d-4e7365e28ffmr4193155f8f.26.1797247744576; 
 Mon, 14 Dec 2026 03:29:04 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261266sm10146608f8f.46.2026.12.14.03.29.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:29:04 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Mon, 14 Dec 2026 12:29:00 +0100
Message-ID: <20261214112901.888458-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/unrar: fix CVE-2026-14191
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dW5yYXIgNi4yLjEyIGlzIGFmZmVjdGVkIGJ5IENWRS0yMDI2LTE0MTkxLCBhbiBvdXQtb2YtYm91
bmRzIGhlYXAgd3JpdGUKaW4gdGhlIFJBUjUgcmVjb3Zlcnkgdm9sdW1lIGNvZGUgKFJlY1ZvbHVt
ZXM1OjpSZWFkSGVhZGVyKCkpLgoKVXBzdHJlYW0gZml4ZWQgaXQgaW4gdW5yYXIgNy4yLjcsIGJ1
dCBkb2VzIG5vdCBtYWludGFpbiB0aGUgNi54IHNlcmllcy4KSW5zdGVhZCBvZiBhIGJ1bXAgdG8g
YSBuZXcgbWFqb3IgdmVyc2lvbiwgYmFja3BvcnQgdGhlIHJlY3ZvbDUuY3BwCmNoYW5nZSBvZiA3
LjIuNywgd2hpY2ggYXBwbGllcyB0byA2LjIuMTIgd2l0aCBhbiBvZmZzZXQgb25seS4KCihhbHRl
cm5hdGl2ZSB0byBjb21taXQgMDY5NDg4NjhiZmJjMThhZDNjMmIyYTJmMTM1ODc4OGRiNjk4MjEz
ZSkKClNpZ25lZC1vZmYtYnk6IFJhcGhhw6tsIE3DqWxvdHRlIDxyYXBoYWVsLm1lbG90dGVAbWlu
ZC5iZT4KLS0tCiBwYWNrYWdlL3VucmFyLzAwMDEtRml4LUNWRS0yMDI2LTE0MTkxLnBhdGNoIHwg
NTAgKysrKysrKysrKysrKysrKysrKysrCiBwYWNrYWdlL3VucmFyL3VucmFyLm1rICAgICAgICAg
ICAgICAgICAgICAgIHwgIDMgKysKIDIgZmlsZXMgY2hhbmdlZCwgNTMgaW5zZXJ0aW9ucygrKQog
Y3JlYXRlIG1vZGUgMTAwNjQ0IHBhY2thZ2UvdW5yYXIvMDAwMS1GaXgtQ1ZFLTIwMjYtMTQxOTEu
cGF0Y2gKCmRpZmYgLS1naXQgYS9wYWNrYWdlL3VucmFyLzAwMDEtRml4LUNWRS0yMDI2LTE0MTkx
LnBhdGNoIGIvcGFja2FnZS91bnJhci8wMDAxLUZpeC1DVkUtMjAyNi0xNDE5MS5wYXRjaApuZXcg
ZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAwLi40MGFjMmQ0ZGFjCi0tLSAvZGV2L251
bGwKKysrIGIvcGFja2FnZS91bnJhci8wMDAxLUZpeC1DVkUtMjAyNi0xNDE5MS5wYXRjaApAQCAt
MCwwICsxLDUwIEBACitGcm9tIDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiA9P1VURi04P3E/UmFwaGE9QzM9QUJs
PTIwTT1DMz1BOWxvdHRlPz0gPHJhcGhhZWwubWVsb3R0ZUBtaW5kLmJlPgorRGF0ZTogTW9uLCAx
NCBEZWMgMjAyNiAxMjowMTowNyArMDEwMAorU3ViamVjdDogW1BBVENIXSBGaXggQ1ZFLTIwMjYt
MTQxOTEKK01JTUUtVmVyc2lvbjogMS4wCitDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJz
ZXQ9VVRGLTgKK0NvbnRlbnQtVHJhbnNmZXItRW5jb2Rpbmc6IDhiaXQKKworUmVjVm9sdW1lczU6
OlJlYWRIZWFkZXIoKSByZWFkcyB0aGUgbnVtYmVyIG9mIGRhdGEgYW5kIHJlY292ZXJ5Cit2b2x1
bWVzIGZyb20gdGhlIGhlYWRlciBvZiBlYWNoIC5yZXYgZmlsZSwgYnV0IGFsbG9jYXRlcyBSZWNJ
dGVtcworb25seSBmb3IgdGhlIGZpcnN0IC5yZXYgZmlsZS4gQSBzdWJzZXF1ZW50IC5yZXYgZmls
ZSBjYW4gZGVjbGFyZSBhCitsYXJnZXIgdG90YWwuIFJlY051bSBpcyB0aGVuIGNoZWNrZWQgYWdh
aW5zdCB0aGUgbmV3IHRvdGFsLCBub3QKK2FnYWluc3QgdGhlIHNpemUgb2YgUmVjSXRlbXMsIHdo
aWNoIGNhdXNlcyBhbiBvdXQtb2YtYm91bmRzIGhlYXAKK3dyaXRlLgorCitSZWplY3QgYSAucmV2
IGZpbGUgd2hlbiBpdHMgdm9sdW1lIGNvdW50cyBhcmUgZGlmZmVyZW50IGZyb20gdGhlCitjb3Vu
dHMgb2YgdGhlIGZpcnN0IC5yZXYgZmlsZS4KKworVGhpcyBpcyB0aGUgcmVjdm9sNS5jcHAgY2hh
bmdlIG9mIHVucmFyIDcuMi43LCBhcHBsaWVkIHRvIDYuMi4xMi4KKworQ1ZFOiBDVkUtMjAyNi0x
NDE5MQorVXBzdHJlYW06IGh0dHBzOi8vd3d3LnJhcmxhYi5jb20vcmFyL3VucmFyc3JjLTcuMi43
LnRhci5negorU2lnbmVkLW9mZi1ieTogUmFwaGHDq2wgTcOpbG90dGUgPHJhcGhhZWwubWVsb3R0
ZUBtaW5kLmJlPgorLS0tCisgcmVjdm9sNS5jcHAgfCAxMSArKysrKysrKystLQorIDEgZmlsZSBj
aGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1naXQgYS9y
ZWN2b2w1LmNwcCBiL3JlY3ZvbDUuY3BwCitpbmRleCAyZDljOTQ3Li42ODRkNDIxIDEwMDY0NAor
LS0tIGEvcmVjdm9sNS5jcHAKKysrKyBiL3JlY3ZvbDUuY3BwCitAQCAtNDY1LDkgKzQ2NSwxNiBA
QCB1aW50IFJlY1ZvbHVtZXM1OjpSZWFkSGVhZGVyKEZpbGUgKlJlY0ZpbGUsYm9vbCBGaXJzdFJl
dikKKyAKKyAgIGlmIChSYXcuR2V0MSgpIT0xKSAvLyBWZXJzaW9uIGNoZWNrLgorICAgICByZXR1
cm4gMDsKKy0gIERhdGFDb3VudD1SYXcuR2V0MigpOworLSAgUmVjQ291bnQ9UmF3LkdldDIoKTsK
KysKKysgIHVpbnQgQ3VyRGF0YUNvdW50PVJhdy5HZXQyKCk7CisrICB1aW50IEN1clJlY0NvdW50
PVJhdy5HZXQyKCk7CisrICBpZiAoIUZpcnN0UmV2ICYmIChDdXJEYXRhQ291bnQhPURhdGFDb3Vu
dCB8fCBDdXJSZWNDb3VudCE9UmVjQ291bnQpKQorKyAgICByZXR1cm4gMDsKKysKKysgIERhdGFD
b3VudD1DdXJEYXRhQ291bnQ7CisrICBSZWNDb3VudD1DdXJSZWNDb3VudDsKKyAgIFRvdGFsQ291
bnQ9RGF0YUNvdW50K1JlY0NvdW50OworKworICAgdWludCBSZWNOdW09UmF3LkdldDIoKTsgLy8g
TnVtYmVyIG9mIHJlY292ZXJ5IHZvbHVtZS4KKyAgIGlmIChSZWNOdW0+PVRvdGFsQ291bnQgfHwg
VG90YWxDb3VudD5NYXhWb2x1bWVzKQorICAgICByZXR1cm4gMDsKZGlmZiAtLWdpdCBhL3BhY2th
Z2UvdW5yYXIvdW5yYXIubWsgYi9wYWNrYWdlL3VucmFyL3VucmFyLm1rCmluZGV4IDBhNjFiY2Zj
YmEuLjhlMjJmMjhkZTcgMTAwNjQ0Ci0tLSBhL3BhY2thZ2UvdW5yYXIvdW5yYXIubWsKKysrIGIv
cGFja2FnZS91bnJhci91bnJhci5tawpAQCAtMTEsNiArMTEsOSBAQCBVTlJBUl9MSUNFTlNFID0g
dW5yYXIKIFVOUkFSX0xJQ0VOU0VfRklMRVMgPSBsaWNlbnNlLnR4dAogVU5SQVJfQ1BFX0lEX1ZF
TkRPUiA9IHJhcmxhYgogCisjIDAwMDEtRml4LUNWRS0yMDI2LTE0MTkxLnBhdGNoCitVTlJBUl9J
R05PUkVfQ1ZFUyArPSBDVkUtMjAyNi0xNDE5MQorCiBkZWZpbmUgVU5SQVJfQlVJTERfQ01EUwog
CSQoVEFSR0VUX01BS0VfRU5WKSAkKE1BS0UpIENYWD0iJChUQVJHRVRfQ1hYKSIgU1RSSVA9Ii9i
aW4vdHJ1ZSIgXAogCQlDWFhGTEFHUz0iJChUQVJHRVRfQ1hYRkxBR1MpIC1wdGhyZWFkIC1zdGQ9
YysrMTEiIFwKLS0gCjIuNTQuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
