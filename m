Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B0A606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UXnV0HqV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 508646060E;
	Sun, 13 Dec 2026 14:52:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PF4WrLsOTsPH; Sun, 13 Dec 2026 14:52:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC91E60639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173540;
	b=ePPcc5/NUFZ6AXnH+Ko+gxSLb4zLeqIIMOmrEoUBBRChr+X4OpKKfCAZuzMaRJJNoYEk
	 aPSzJ4GkwlzFHLEAWFpcCfPPqgXYytDGEMW9Z8cJxNuxTus80mkmA3kYD9GmNo2qhL4i3
	 hf6ze6vs+e8lymPtnMfitfNmAGVOOAh+QL+GQ8nA9fC1jvXOBd0WMFvY7Uz4vanOLqlqY
	 Bkxyypx7CqedKiKkrbaJ3HbDfOtsAXEsD0RAXSRTS7BL3nq57IF3ES89l0NiQDOUulGJ7
	 cRWmAgP8GqIEfkjacmiPwE441VIa0/tDT44JCdjnucxW4kJGC1RRCH+g+4LtiFrhalQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ib1g5MF3QQ95bTJxErP50kLhnjCmYsCAp+A/mC/Uadk=;
	b=WjwehENfrSR1X1YYHDAhBfbAqYlJlufHoDUZo0gnIaHb2g46hJ1YHtSH5yQMQfLPl06j
	 +E+G9s8zy+2/u9C0rIqziiS1MhblFbVCrtn9tDOcs11VttRcsg34EoloA75PSDfpAkYeV
	 sHb/3qccc5XNzGPSchRP83blE4vjXfEqe9VJveMBhR/Z3pmbqm77owh+hX1jHwRqGc/Au
	 J5dURFffNN9JRQ8ouz7Xzai3YV7EHJT6wQLUDd59ccFCeLt9mLUjXmpWQUq2x7aj4S+em
	 SUUUlm0yIsIe5zq5tToefmKOr7dvW5bM27fV2NQaA4kIc3ra/zDsBoQxVA3FNCB3eRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173540;
	bh=ib1g5MF3QQ95bTJxErP50kLhnjCmYsCAp+A/mC/Uadk=;
	h=Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=UXnV0HqV8XuUaI14zEv9u3M9yQ6tRbOp6WkuD6/cxylD4AaucG7Q2smX4BIazRoQ4
	 K0Pl85pM4JZ196FpHWX+o06mfCRQtZvJzyj275BaUdVqAD6YaIdev+oViZrMcIOKUu
	 QDJjQdD42PhHGPzLcENP+MptJP7UhgBQMeuKwCUO1ikSSN2lzGkOtdJc8JI+0G424z
	 D3Sad6upS4lE1tQbQy7pVUFKrDE8+TWyo2RGk9qOcP7JeeWbay51qdAdSieqjPrqN/
	 d0XiaO+D3GdY7iWc1fpslVdtGpSCH6legN3CThcAXXFOgXeAyogauwcx3jHqEM9vMs
	 Uf28WdeD7R7KA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC91E60639;
	Sun, 13 Dec 2026 14:52:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3479B8F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1937860624
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qwpeL-Ogg5Ej for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C061F6060C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C061F6060C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6EA371A1A5C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F75960887;
 Sun, 13 Dec 2026 14:52:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8255511ED0169; Sun, 13 Dec 2026 15:52:09 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:54 +0100
Message-Id: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAxA0V8ZebawRlfRXxEp24wzzrWhqUMY+
 3c7fTxcuAsoJSaFc7VAopmVYyiwuwr6RxsGMnwrBqzRWbR7w5OkOJPPUfzUjnTnF3kNLELZHB0
 eGtc52+AJykJS6Z/f/nL9W9/dk/q8PWFdv71tCmiAAAAA
X-Change-ID: 20261213-improve_top_makefile_snippet-762456b61529
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 0/5] docs: slightly improve the top makefile
 example
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Alexis_Lothor=C3=A9_via_buildroot?= <buildroot@buildroot.org>
Reply-To: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sIHRoaXMgc21hbGwgc2VyaWVzIGFpbXMgdG8gaW1wcm92ZSBhIGJpdCB0aGUgc3VnZ2Vz
dGVkIGxheW91dCB0bwprZWVwIGN1c3RvbWl6YXRpb25zIG91dCBvZiB0aGUgYnVpbGRyb290IHRy
ZWUsIGVzcGVjaWFsbHkgYXJvdW5kIGhvdyB0bwp3cml0ZSBhIHRvcCBsZXZlbCBtYWtlZmlsZS4K
LSBmaXJzdCA0IGNvbW1pdHMgZml4IGEgZmV3IGlzc3VlcyB3aXRoIHRoZSBleGlzdGluZyBzYW1w
bGUsIHBvdGVudGlhbGx5CiAgcHJldmVudGluZyBmcm9tIHVzaW5nIGl0IGRpcmVjdGx5Ci0gdGhl
IGxhc3QgY29tbWl0IG1ha2UgdGhlIHRvcCBsZXZlbCBtYWtlZmlsZSBzbmlwcGV0IGdvIGEgYml0
IGZ1cnRoZXIKICBhbmQgaGFuZGxlIGEgYmFzaWMgYnVpbGQgY29tbWFuZCBhcyB3ZWxsCgpUaGUg
aXNzdWVzIGZpeGVkIGJ5IHRoZSBmaXJzdCBjb21taXRzIGhhdmUgYmVlbiByZXByb2R1Y2VkIG9u
IDIwMjUuMDIueAoKU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90aG9y
ZUBib290bGluLmNvbT4KLS0tCkFsZXhpcyBMb3Rob3LDqSAoNSk6CiAgICAgIGRvY3MvbWFudWFs
OiBmaXggc21hbGwgdHlwbyBpbiB0aGUgdG9wIG1ha2VmaWxlIGV4YW1wbGUgZGVzY3JpcHRpb24K
ICAgICAgcGFja2FnZS9kb2MtYXNjaWlkb2MubWs6IHByZXNlcnZlIHRhYnMgaW4gZ2VuZXJhdGVk
IGRvYwogICAgICBkb2NzL21hbnVhbDogc3RvcCBzdWdnZXN0aW5nIHRvIGRpc2FibGUgYnVpbHRp
biBydWxlcwogICAgICBkb2NzL21hbnVhbDogZG8gbm90IGVuY291cmFnZSB0byBtYW51YWxseSB0
d2VhayAuY29uZmlnIGZpbGUKICAgICAgZG9jcy9tYW51YWw6IGFkZCBhIGRlZmF1bHQgYnVpbGQg
dGFyZ2V0IGV4YW1wbGUgaW4gdGhlIHRvcCBtYWtlZmlsZSBleGFtcGxlCgogZG9jcy9tYW51YWwv
Y3VzdG9taXplLWRpcmVjdG9yeS1zdHJ1Y3R1cmUuYWRvYyB8IDIwICsrKysrKysrKysrLS0tLS0t
LS0tCiBwYWNrYWdlL2RvYy1hc2NpaWRvYy5tayAgICAgICAgICAgICAgICAgICAgICAgIHwgIDcg
KysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygt
KQotLS0KYmFzZS1jb21taXQ6IDdmYjEwY2MzMmQ3OTBhZGRiZmM0N2Y1MmM3OGFiYTNlM2JmYTYy
NWQKY2hhbmdlLWlkOiAyMDI2MTIxMy1pbXByb3ZlX3RvcF9tYWtlZmlsZV9zbmlwcGV0LTc2MjQ1
NmI2MTUyOQoKQmVzdCByZWdhcmRzLAotLSAgCkFsZXhpcyBMb3Rob3LDqSA8YWxleGlzLmxvdGhv
cmVAYm9vdGxpbi5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnCmh0
dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
