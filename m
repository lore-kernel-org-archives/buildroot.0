Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4F6606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R7xTDfem
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00AE66062C;
	Sun, 13 Dec 2026 14:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p6Ir2ymJkPJI; Sun, 13 Dec 2026 14:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 395BB6060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797173539;
	b=DHs9KfLhR15tHm7Ns86RZrr3bu6ZNpC59uNziYBkWj4Mz4GVzKUksidwQpc40zLafIom
	 pwuZpmTtKTM/p5zbjc1tZe9hrgdWxSR6jPaNom8S58NiRNXJY/sSHQgwrpxwqC3rPzfk0
	 pZ96MWB/JZItT8mRTAzd5qhhAJSDbTRlmbVj4MN/xP5GbM6cq6TvoaJrP3+cbocsugmY3
	 Yho/Fdzi8I8riD2RPMrnVlvvARbIdDGVD/H6lkRP4gf1aihiaP0NkGwICIMJn0KZkfMIz
	 J7E6rFqw5e8fbdP1cM7AMI7DiDLE2iqQdrFVu/vtiun2lz05pdUVnh5n47qhokcRrCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797173539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:Cc:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=gO7Evx38gprdgLR/XaKDmSd/LbYlgoDwcrI1OEGdxcI=;
	b=O1EksR3RFtC/WuoqFtVAuzDao50oRBeTz8VFLd0xL3ifigfkDHZPL0oGWfSFG6OZKQpp
	 Tfx0lKK+RhpF3vftYhdKpAkUvSulyAL+mJ2CUdJ6VMV0uJxX5JZJbDEPhV5/L1sO9cz0j
	 HnXvmzw0XWNBm/NH/VnqjpNRNcz0wFE4mhRJ+zenk2ch1PDKbzy6YWGbHwH4s0qZEuJiR
	 yCbDkYmXOxxYJ6Znn2RH1UpeI81DymbAKS69ULAH7f1I8ar1Ke94ZJCXM1x4rfM3JrRLa
	 Q4Sq70ANoBzaKZia4QyWdaG970YWuhRZyLuaWoj4X4KnfkEkqWzqsk6qN/apgnz0gng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797173539;
	bh=gO7Evx38gprdgLR/XaKDmSd/LbYlgoDwcrI1OEGdxcI=;
	h=Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=R7xTDfemUouUyQRYgqWHL/qKgxmqLXAZF9x6OwEmLBU4i1n0cq0eGJnn9eqgQQ7Jd
	 NmyJSXhjTyH/+SIhF5Sdxy8G/jkMMrSL3qVvEMfY+FMCtr+snRsp5xv0IFOuJ/f7PM
	 o0MC6dY0Zd/cF1BuU9R5i8ZAMPtQsF1w17uGDLHEFayjv908DpTthZjZccDBcIVnWO
	 70HPM+IZoQNpp/TjQqxlAHcpHxaVNUFj2/JxQ2ZBNk1vlbcU8Li4EDMLXXPukijUXV
	 2/ukTZu1yojHqAhn11Ww5LH8cuxOuRMc3vCqVIRdPH5g93hu3/bIQgxmDp3P2F1NRB
	 618uWtMerfo5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 395BB6060C;
	Sun, 13 Dec 2026 14:52:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 258CB364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1804960622
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hXbPkF96DEXV for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 14:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C07F06060E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=alexis.lothore@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C07F06060E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 14:52:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8A14BC0A2A6;
 Sun, 13 Dec 2026 14:52:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B117460887;
 Sun, 13 Dec 2026 14:52:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E55DB11ED0448; Sun, 13 Dec 2026 15:52:12 +0100 (CET)
Date: Sun, 13 Dec 2026 15:51:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-improve_top_makefile_snippet-v1-1-c0a049e63c79@bootlin.com>
References: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
In-Reply-To: <20261213-improve_top_makefile_snippet-v1-0-c0a049e63c79@bootlin.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Francois Perrad <francois.perrad@gadz.org>, 
 =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/5] docs/manual: fix small typo in the top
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
