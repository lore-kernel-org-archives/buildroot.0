Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F390606A69D
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 15:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B9KhKFef
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E468860AA2;
	Thu, 24 Dec 2026 15:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8RRxA9vPcHqn; Thu, 24 Dec 2026 15:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 57F6060726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124949;
	b=OP/EKQ7suVAwfza8catr51/xnyowkBUa/UKX8Oo6itcfZEfMR5A8zOZmd3bPcDjrrtSr
	 ASn10dN8TPYg/IaYFOp83d69HxVaRrKl1LqLNzktsA6NKHKTHWfDBL+RaH2p6vGqaKoHx
	 P8VF3wQO0clYv66Q53huxI5nGEEjqiuNVkCNqMUqxkCg42622gufB8DiyXXgvqJhnziZD
	 36AybM++Cy6KCvZ4I8jlCHzSoK6YzeKBRtxoGb5LOp76wsrIZmxj9fvcWDQhdZkrY6rrR
	 E8EB5SItkjjHll4NT8K+yCH9vaf30PiuGQc37uQlZ4AVFbcbBRevAXbCjG9ErIxfgig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BjU4XfYOdvfuQowqt7QS8obi8Uo6+vKkWntNx1uxsJc=;
	b=nACu6EtTvoGq4dlOwLC4lc2lmvfu7DyXxII2LDs6YiCd5E375J88MxQNzuy5IfwX6t5v
	 +dMC5F6bOLaLJAAPk05Pux8FLOOE1Y3y8X3Hcr3JfY5Qklg3HDBqSMnwRd7ByItyNPLOT
	 n+lU6LCQ/jd6Dq/0C/LeeLDed4nw2+G69NX5kBT7Jw895WYxyQg0KWgtaMyVw2fQGXutf
	 B4Z67w8E1hHfeNyVoMbinVhhvWXRguwREEXMQf9wCQWP0yA0RIE7BTpIDBYqZTWIRUw6A
	 BJFC1/FM0veU0qdSWkvZd5s+twtf505S6UGS74N9gN21tXyfEgzfqGxlqGriCUebyyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124949;
	bh=BjU4XfYOdvfuQowqt7QS8obi8Uo6+vKkWntNx1uxsJc=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=B9KhKFefNfkIVCTJwKS2EfNueSvbQZNuKY14J2E30wnEytihQiBnupO/waDouoS6r
	 PevOmC/Lp0QF3c3A3jDSkj7zn8Q6W6lrbeArlUukpheO+wYR0GHCHSObRcjsulIyZX
	 /f1ckl/MIDV905to2I65WRKJtwiz45iTE16rj/qD8wb6y/k90UPB0ff12ulnd6JXF8
	 5J33jWbMDJltJHyZHfHNNK9VcfVxLtG66ku8DAlLw2A6H+nFSp8wrh+I0lsNNA/uqT
	 w+RfqEifz5Kv2k+qrhyR2P286zfcb1nvI358DQSzwc8GPMi9hyVE8ZxmgtanixGfSk
	 +T3dC+H+ZI1DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57F6060726;
	Thu, 24 Dec 2026 15:09:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 045D1389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:09:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DDA5E60726
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7519pbSBgBI1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 15:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2E0EF605C7
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2E0EF605C7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:09:05 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4f14dee8137so602894f8f.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:09:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798124943; x=1798729743;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sHBQyfLv13hOxsXSjtDSU1ooIdsO7+QACR+ZMujQpSE=;
 b=CcZDvYhk+FjAlVXMLtx2Y2OnsR620Pyf80XJtcQRJHVl/7axpSyKKS+7OZmn/Lbomx
 r6PzHsva1yS/HUJMdycYx0eMtzGM9c/7LqFoutoa5o/C/qS+EUh66ylnrRMG8MCoFcSz
 8e+bx6X+9hJf/FJkwbvYfTSFboY3JkITrNbHe7CGyakr5DNCjPYj5JQsTg6NkiK1Sx7o
 bJj4Pu84qb/z20EGtIlWmYD2CrpCgj1n0yOdPfAeDoc7BLzusGt95xLbRMq8w1FrAtqf
 70dVUuc0jvb2rOkMDSNOevDAydd/4EncovEGeI65Ckug0NUKKE3dbFPHrsUtygu794z4
 mwbA==
X-Gm-Message-State: AB4q+uFtZEg6cq8wnMzySox5x9Pg50cbkFbaScuwGxt31s108fUmp/Tr
 UHHSYQVHBB3aFh73+DVk5MFyn3W0zmlDS/C3LUKx7AXY7ryet43rVz7ImZTwCpvp1CRQHVd2Fez
 R8wpv7PU=
X-Gm-Gg: AZFdTZcD7UrOu9YRlRf9bGc5W8/ipVaHAqwkqHuKceY90uqno9FK1mDtd3/ah6Q0ay7
 dW9sqWml6EVtA666H2q0eNDJKF2az7VIY2BEqQvGPvz1A2fGVzVeVYYeO8KV8xm7u/PF0dmbXwT
 8a2S49/yDdp5R8W+mqTYSDe4L03ElKBupWH9CFUUf1ZCEuT6ZcCVy8dbOn+RQiToJDWuj4d7LFM
 v3tXsk8S15dQtWL7stusFJypX1Ov3PDGmsUcU8qY4417L/7eMrhNrF2AkM9J4DwffVCU6DE/B0L
 WOJonnmy8LjpoqiDEffJqr2RGaRFGGCapmrhf7Vs8g2f1GVlkp0kKa46RE2lHIb8BU7DYZbzmRh
 kpm331l4VP6nr2HOkTlYKmZXKALHW/SFsqcC0q0RH4v9hApJR08eFHVX2+YW6x/zEYo3K5X/5dE
 aAqfszhJbwkWIjWlI4J085TRFkNQW0Y7cr/mu+K7zOLV+ihnByYdnaXaS4z/ZOrAmEPzYzjA1u4
 bbf8RMz/ic7QRvfACvuuKrPX9Epk0tCVWGf7imj/JK86CR2UjmwUUX7fBqtoxx/j8G65AzCe3ct
 nucqlo14R27gfIWIVd6ShzGsAsOgfIPSy+64BTsIhMhJv4wqfvPe
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4f00e0e021bmr18606663f8f.35.1798124943624; 
 Thu, 24 Dec 2026 07:09:03 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm16195699f8f.10.2026.12.24.07.09.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 07:09:03 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 16:08:53 +0100
Message-ID: <20261224150855.1027672-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/tpm2-tss: fix FAPI build with
 glibc fortification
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5j
b20+CgpUaGUgRkFQSSBpbXBsZW1lbnRhdGlvbiBkZWZpbmVzIGl0cyBvd24gdmFzcHJpbnRmKCks
IHdoaWNoIGNvbmZsaWN0cwp3aXRoIHRoZSBhbHdheXNfaW5saW5lIHdyYXBwZXIgcHJvdmlkZWQg
YnkgZ2xpYmMuIFRoaXMgYnJlYWtzIHRoZQpidWlsZCB3aXRoIC1PZmFzdCBhbmQgX0ZPUlRJRllf
U09VUkNFPTMuCgpHaXZlIHRoZSBoZWxwZXIgYSBwcml2YXRlIG5hbWUgYW5kIG1ha2UgaXQgc3Rh
dGljLgoKRml4ZXM6Cmh0dHBzOi8vYXV0b2J1aWxkLmJ1aWxkcm9vdC5vcmcvcmVzdWx0cy84MWY5
YTE2Njk4ZTExMTc1MzBhZTNhZDc3NjMwYTdmNzYxMjE2YWY4CgpGaXhlczogODlmM2Q5MGUyNGJi
ICgicGFja2FnZS90cG0yLXRzczogYnVtcCB2ZXJzaW9uIHRvIDMuMC4xIikKU2lnbmVkLW9mZi1i
eTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+
ClNpZ25lZC1vZmYtYnk6IFRob21hcyBQZXRhenpvbmkgPHRob21hcy5wZXRhenpvbmlAYm9vdGxp
bi5jb20+CihjaGVycnkgcGlja2VkIGZyb20gY29tbWl0IDE4OTc1MDYwMTJhMzgxNGY4OGMwZDE3
MjRhZjg1YjkyNWZkNzk2NjYpCltSYXBoYcOrbDogcmVuYW1lIHRvIDAwMDIsIHJlZnJlc2ggZm9y
IHRwbTItdHNzIDMuMi4zXQpTaWduZWQtb2ZmLWJ5OiBSYXBoYcOrbCBNw6lsb3R0ZSA8cmFwaGFl
bC5tZWxvdHRlQG1pbmQuYmU+Ci0tLQogLi4uZWVwLXZhc3ByaW50Zi1pbXBsZW1lbnRhdGlvbi1w
cml2YXRlLnBhdGNoIHwgNDQgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDQ0
IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYWNrYWdlL3RwbTItdHNzLzAwMDIt
ZmFwaS1rZWVwLXZhc3ByaW50Zi1pbXBsZW1lbnRhdGlvbi1wcml2YXRlLnBhdGNoCgpkaWZmIC0t
Z2l0IGEvcGFja2FnZS90cG0yLXRzcy8wMDAyLWZhcGkta2VlcC12YXNwcmludGYtaW1wbGVtZW50
YXRpb24tcHJpdmF0ZS5wYXRjaCBiL3BhY2thZ2UvdHBtMi10c3MvMDAwMi1mYXBpLWtlZXAtdmFz
cHJpbnRmLWltcGxlbWVudGF0aW9uLXByaXZhdGUucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMDAwMDAwMDAwMC4uM2U3YjMwNGE3ZAotLS0gL2Rldi9udWxsCisrKyBiL3BhY2thZ2Uv
dHBtMi10c3MvMDAwMi1mYXBpLWtlZXAtdmFzcHJpbnRmLWltcGxlbWVudGF0aW9uLXByaXZhdGUu
cGF0Y2gKQEAgLTAsMCArMSw0NCBAQAorRnJvbSAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2l1bGlvIEJlbmV0
dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+CitEYXRlOiBXZWQsIDIz
IERlYyAyMDI2IDIyOjEzOjA3ICswMTAwCitTdWJqZWN0OiBbUEFUQ0hdIEZBUEk6IGtlZXAgdGhl
IHZhc3ByaW50ZiBpbXBsZW1lbnRhdGlvbiBwcml2YXRlCisKK1RoZSBsb2NhbCB2YXNwcmludGYg
ZGVmaW5pdGlvbiBjb25mbGljdHMgd2l0aCB0aGUgYWx3YXlzX2lubGluZQord3JhcHBlciBmcm9t
IGdsaWJjIHdoZW4gYnVpbGRpbmcgd2l0aCBfRk9SVElGWV9TT1VSQ0UuIFVzZSBhIHByaXZhdGUK
K25hbWUgYW5kIGludGVybmFsIGxpbmthZ2Ugc2luY2Ugb25seSBpZmFwaV9hc3ByaW50ZiBjYWxs
cyBpdC4KKworVXBzdHJlYW06IGh0dHBzOi8vZ2l0aHViLmNvbS90cG0yLXNvZnR3YXJlL3RwbTIt
dHNzL3B1bGwvMzIzMAorU2lnbmVkLW9mZi1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5l
dHRpQGJlbmV0dGllbmdpbmVlcmluZy5jb20+CitbUmFwaGHDq2w6IHJlZnJlc2ggZm9yIDMuMi4z
XQorU2lnbmVkLW9mZi1ieTogUmFwaGHDq2wgTcOpbG90dGUgPHJhcGhhZWwubWVsb3R0ZUBtaW5k
LmJlPgorLS0tCisgc3JjL3RzczItZmFwaS9pZmFwaV9oZWxwZXJzLmMgfCA2ICsrKy0tLQorIDEg
ZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCisKK2RpZmYgLS1n
aXQgYS9zcmMvdHNzMi1mYXBpL2lmYXBpX2hlbHBlcnMuYyBiL3NyYy90c3MyLWZhcGkvaWZhcGlf
aGVscGVycy5jCitpbmRleCA1YzU3NDcxLi43ODNlZjk4IDEwMDY0NAorLS0tIGEvc3JjL3RzczIt
ZmFwaS9pZmFwaV9oZWxwZXJzLmMKKysrKyBiL3NyYy90c3MyLWZhcGkvaWZhcGlfaGVscGVycy5j
CitAQCAtNTIyLDggKzUyMiw4IEBAIGlmYXBpX1RQTVRfUFVCTElDX2NtcChUUE1UX1BVQkxJQyAq
aW4xLCBUUE1UX1BVQkxJQyAqaW4yKQorICAqIEByZXR2YWwgaW50IFRoZSBzaXplIG9mIHRoZSBz
dHJpbmcgZmYgdGhlIHByaW50aW5nIHdhcyBzdWNjZXNzZnVsLgorICAqIEByZXR2YWwgLTEgaWYg
bm90IGVub3VnaCBtZW1vcnkgY2FuIGJlIGFsbG9jYXRlZC4KKyAgKi8KKy1pbnQKKy12YXNwcmlu
dGYoY2hhciAqKnN0ciwgY29uc3QgY2hhciAqZm10LCB2YV9saXN0IGFyZ3MpCisrc3RhdGljIGlu
dAorK2lmYXBpX3Zhc3ByaW50ZihjaGFyICoqc3RyLCBjb25zdCBjaGFyICpmbXQsIHZhX2xpc3Qg
YXJncykKKyB7CisgICAgIGludCBzaXplID0gMDsKKyAgICAgdmFfbGlzdCB0bXBhOworQEAgLTU2
MCw3ICs1NjAsNyBAQCBpZmFwaV9hc3ByaW50ZihjaGFyICoqc3RyLCBjb25zdCBjaGFyICpmbXQs
IC4uLikKKyAgICAgaW50IHNpemUgPSAwOworICAgICB2YV9saXN0IGFyZ3M7CisgICAgIHZhX3N0
YXJ0KGFyZ3MsIGZtdCk7CistICAgIHNpemUgPSB2YXNwcmludGYoc3RyLCBmbXQsIGFyZ3MpOwor
KyAgICBzaXplID0gaWZhcGlfdmFzcHJpbnRmKHN0ciwgZm10LCBhcmdzKTsKKyAgICAgdmFfZW5k
KGFyZ3MpOworICAgICBpZiAoc2l6ZSA9PSAtMSkKKyAgICAgICAgIHJldHVybiBUU1MyX0ZBUElf
UkNfTUVNT1JZOworLS0gCisyLjQ3LjMKKwotLSAKMi41NC4wCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxk
cm9vdEBidWlsZHJvb3Qub3JnCmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2J1aWxkcm9vdAo=
