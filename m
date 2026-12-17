Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E31E606A329
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z60DXAU1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DF81822B7;
	Thu, 17 Dec 2026 17:47:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R-4GTPjPh5hT; Thu, 17 Dec 2026 17:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 18ABE8227E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529645;
	b=SKy0ht60+HToLVyAeusrollT0cnO/dUeBkQcd1DD9oo4UBDlSDRrM2G1y6pxB6ls8Rc+
	 emgex6Ljnk3Us5/tXfPhfIlA0MzyFEmfThGoA75a4oHXO5kfvhSO2IMH9x9D4+LalSe8r
	 pSsTaQT/bIEVbZiNWk4joiqhzf0Fe1LOrCPv1eZ125THyFYkm2DO41crX8go3PGZl3Vw8
	 Vpn0CkfPPAPbCiVPpPhjeitMDZIyCCRgwKyGvxcnxPMMBEQ2gSZW7wlahAtnQUkskgZ3w
	 jv0nl34fDjECu3cBraNxsTxQsMSAzHyd23FvMgHsYjyYxVlVpk68LKt+nceSMSzvQYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gO7Evx38gprdgLR/XaKDmSd/LbYlgoDwcrI1OEGdxcI=;
	b=Ee8Ka8l+I7CUYyeHn+MwFOgS9gztLQepoVkyDBLYb9zLU9qUSSAWmmOOvD1CpGb1EAPP
	 KosRXl2tPtdGGXNjG8Ak+CcCxSsGdnMIZx0YdWj3O8KlMC+updnhYIJJC16WBQTqmael3
	 +PdrtN+ojclLLNm5PRwUmT6IcgLcVy4CAK+3HE8AKzaqMjew1qJQ6nkvK3+lsCN1rJFyw
	 AoUV42/DY8PxFMeQMakNGmSv5UxOeNZq3XwIRqdZ4NzxWynfdrAw4LWn/X/ceL4vZgqla
	 DP/3bcahFbkXYPiq99MXlIBmWq4Awg0rsA6W2MHdAsNhxSgohLfgbhHSWm+Ct1vBAjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797529645;
	bh=gO7Evx38gprdgLR/XaKDmSd/LbYlgoDwcrI1OEGdxcI=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Z60DXAU1wy9H3gn6xJn9QYSx8vfsxR4ceqlcSzfmHym0AgYKDdk0WXdQR/cGi9c8N
	 QxnuTu2+5kTQ3w0NrrGhfoCsrY39ir4e+3vPBizt5e28jcvVJLUcX5I6a83KEgEOkK
	 A4kmBH6wU125sJg6Ey8Dz4GhHeIQMMhAB7gxKtDUGPIhvERju/5TlCzfVhAjOjiY+a
	 kojd1Kjn5Fbpe/cz2JWHmqmtHad9A8kM4kprvJQs5kTNoftjn58vNykHpyyJryKt1l
	 4wW5x2abP1Bi0H40CUB9spuNmithMBM8BW6EQ01iN3nTnXcUuFTIkT5jd+KfYHyW0J
	 SHBPiAYcDoW6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18ABE8227E;
	Thu, 17 Dec 2026 17:47:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 57CD575E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 49F3F60F61
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CY0qLjz6Yc-l for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 17:47:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1CD360F3E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D1CD360F3E
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 17:47:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 69FA1C072AE;
 Thu, 17 Dec 2026 17:47:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1B7B60439;
 Thu, 17 Dec 2026 17:47:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7667B103C1285; Thu, 17 Dec 2026 18:47:15 +0100 (CET)
Date: Thu, 17 Dec 2026 18:47:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-improve_top_makefile_snippet-v2-1-faff3e26391c@bootlin.com>
References: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
In-Reply-To: <20261217-improve_top_makefile_snippet-v2-0-faff3e26391c@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 1/5] docs/manual: fix small typo in the top
 makefile example description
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRlc2NyaXB0aW9uIG1lbnRpb25zICJvdXRwdXRzIiB3aGlsZSB0aGUgbWFrZWZpbGUgc2Ft
cGxlIHVzZXMKIm91dHB1dCIuCgpSZS1zeW5jIHRoZSBkZXNjcmlwdGlvbiB3aXRoIHRoZSBtYWtl
ZmlsZSBzbmlwcGV0LgoKU2lnbmVkLW9mZi1ieTogQWxleGlzIExvdGhvcsOpIDxhbGV4aXMubG90
aG9yZUBib290bGluLmNvbT4KLS0tCiBkb2NzL21hbnVhbC9jdXN0b21pemUtZGlyZWN0b3J5LXN0
cnVjdHVyZS5hZG9jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9tYW51YWwvY3VzdG9taXplLWRpcmVjdG9yeS1z
dHJ1Y3R1cmUuYWRvYyBiL2RvY3MvbWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJl
LmFkb2MKaW5kZXggOTYzZTdhNTlhZTc3Li5lZmMzYzRkODQyZDUgMTAwNjQ0Ci0tLSBhL2RvY3Mv
bWFudWFsL2N1c3RvbWl6ZS1kaXJlY3Rvcnktc3RydWN0dXJlLmFkb2MKKysrIGIvZG9jcy9tYW51
YWwvY3VzdG9taXplLWRpcmVjdG9yeS1zdHJ1Y3R1cmUuYWRvYwpAQCAtMTI3LDcgKzEyNyw3IEBA
IGJyMi1leHRlcm5hbCBjb25maWd1cmF0aW9ucywgZXRjLgogQSBiYXNpYyBNYWtlZmlsZSBsb29r
cyBsaWtlIHRoaXMuIEl0IGFzc3VtZXMgdGhlIGJ1aWxkcm9vdCBzb3VyY2UgaXMgYXZhaWxhYmxl
CiAoZS5nLiBhcyBhIGdpdCBzdWJtb2R1bGUpIGluIHRoZSArYnVpbGRyb290KyBzdWJkaXJlY3Rv
cnkuIEl0IG1ha2VzIHN1cmUgdGhhdAogdGhlIGRvd25sb2FkIGRpcmVjdG9yeSBpcyBzaGFyZWQg
YmV0d2VlbiBkaWZmZXJlbnQgYnVpbGRzLCBhbmQgaXQgb3JnYW5pemVzCi10aGUgb3V0cHV0IGRp
cmVjdG9yaWVzIGluIGEgc3RydWN0dXJlIHVuZGVyICtvdXRwdXRzLysuCit0aGUgb3V0cHV0IGRp
cmVjdG9yaWVzIGluIGEgc3RydWN0dXJlIHVuZGVyICtvdXRwdXQvKy4KIAogLS0tLQogIyBTUERY
LUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMAoKLS0gCjIuNTYuMQoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApi
dWlsZHJvb3RAYnVpbGRyb290Lm9yZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1h
bi9saXN0aW5mby9idWlsZHJvb3QK
