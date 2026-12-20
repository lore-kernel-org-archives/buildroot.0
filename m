Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0743606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 19:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AAuF144I;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=XAGCRjm5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5519280863;
	Sun, 20 Dec 2026 19:57:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqGu1-1GkGmQ; Sun, 20 Dec 2026 19:57:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BE348083A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797796620;
	b=iwjyvkNYYH02XZO/0ts4Wb6HVvk/9aumTGzLetUP8VDayV898jL616t2antQel8ooQ6G
	 cMDaj/0+vbaiaOUPLvpzAktDHLunsrOEN4oR+vpWR7ND2VBvmS81BS2p3uokU67Ib8eHh
	 NUYScOt6LwofkxOydQEgtHY5oDU/U6NHvngmOTUKTXCzrxQChigrIPGIl2S6eUhUaRq6d
	 hZRDQop3Ym7gTgjUpl4iArX2ru0iYYU332gTKO2prgrtx+knThHJSM092j6y8LhEcC8u9
	 BPjk61AqdkBVKO2DqTF6rxeJKiS6DD+fMvzKAXplusr39GoDodyA/0nAtX152DDi/bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797796620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6+yyfWoeZThlIXJGpKBl86JYM11h98rOF7uHu8KWjDg=;
	b=YoaxzG2gcKN8bbXiAGE5Wlo2uDba/PymtIYxxQP86t54d0MllbLr65G1wXvSh+3n0FJB
	 j6p9eO7Fy8vCIZMtzzKKunuZJgcRQLjzXi/FscSdVOl2heOMyfqKB4Y2r6P5BexsJP04d
	 yK40pibN4w+/wE2ghElffTFcVkQ4aFfYcdkZs7CdJpinsf1gfVARrCJ0QdrGSpWYQz1/G
	 6clMSk47qb6q6DbqRU0FyUumJaTROG4ihwQLNSX7dmy0oMNHnUKKJbwdzjiiWkqu5E5zO
	 HDq8/Zl4hDAkCf/AlBviovuNUsPJvg7qhSNDH6B+X5vFDOACQtKwiOxy9LZ/FDrR9Lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797796620;
	bh=6+yyfWoeZThlIXJGpKBl86JYM11h98rOF7uHu8KWjDg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AAuF144IJIaWZBqVNd0RAxhv0PCgU6GP0KN1AtAA1FlBT+U9IKBxa3Jn3TRnZaI+G
	 8ojrGTwRe8lvMGgaHo3YwIULWlv9GaRpIFQlwp8R289Vn+4S+dBSEKueWS6Gh984ev
	 hsuDjDvU72PKf2U+jUpQ0uDuZWd2tmj+WzH4dk1XfcMQ2EzjFV/trDiOf/UDT4WPHt
	 VNcrXDkgn1wk6fHVxaoyFWynxQl+hBdV3AFmRdz1SA9tEFbYqP9KPGREmM/u2waRgt
	 +CPlhhS7cEPoxpNsPOWneBttIqyPlA7KJ78yaR1DGV73VECy9D7/Fa1VP+41KOexp6
	 ESdmllJ1j1iZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BE348083A;
	Sun, 20 Dec 2026 19:57:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B3554D32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:56:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 993816061F
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:56:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LA5jHuEu1l5e for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 19:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 112BA6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=XAGCRjm5
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 112BA6061C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797796612;
 bh=G9cSFeAiDRlIA0Gj4dTQIkm3aQeeFtCsFIKrj7C4iKw=;
 h=From:To:Cc:Subject:Date:From;
 b=XAGCRjm5+WQ8K5arpLhcJ7w4bATVE+0bUu5JQIM7ntkCKDSDgWT9SE+nALICwrzFu
 DIsOOsbl9z5AJULHw3u8KjvETWshMOj64ifxiPdCYfGSVvPX8Ykb8tfmNVz6felK9R
 06/Sz+tbCGXH9FIgQRtngKtQxuTKHiScphUMx9ewD5Wyje54rt1J+xuiKjI0LVNX1E
 LwPp5IY2HFL9WLPQP51BjZbw2YJB2GBwFlgIkK/ITjY7eyE0BnnunSpSV90QoLy8KM
 inzO2oKXCXxrgnhKTQOtycl6G9WlA+iN52w5r0QjWszrS0LHxqsxdo6s9yUdZF3xJK
 iSguT0oaEphFA==
X-KAS-Sym: v3:f51bdf72230551df:nTg/RQHOHwn6mdwggonx5lK8BXlRzbYEreE1Pu8bVT4u/
 Box3Ez5mN2vQC/ctTyFwJ21Gnzm2fRjAD3fdtxP3RoKWsZJ5mXEtsAh9XmAHlEFpN9c9500/rTj
 rVSfBeXONVGoDGvdXdx5Tg2w9C4ZQ/N5/+P6vVVUeOEnGBRZHMeoFY7dc5uOhWup60CQUgm35Tj
 SgebLhn8UwSMhgCrsnUUmzPv+BZfmEBINuVNnueebdd94bB3KvHGVp8xOfagpBBuuOhwHLkeL6x
 50FelJ6k4OfaGo1ThZ0NPeZnUK5X6e6iet3u56wQdJlztNxV/uoCv0US1BQQCtnzOV6exZrg==:
 8faz2KmTzw7Vb0T3h5L4mJyO4CF2WASsI+sSuv2w6OGKChCCLLgqtY1egjiyl/2Zq5TxIbp5DcD
 5wWD0JivDjycEvgD4DU51RQih0inPt8y96LG5dshK2B12pbyoybU7+E+0MeMCF6BF0sSTKBSh04
 DPmp0O7jQYk9V2F72qx7HcgSwSjSfr53J+RwzKwwRf+US3oPHSmfFaWK7/+RbG8KzD9FertJgR8
 LUCCWhcYUuZG84RsZu+xFpQY8iaqmctz4EY94sjK9OA87iLYvzqOUqXtU+myfvr8lAW+nMZ/yXC
 Q6gaiavPvC/M+tMU4gCYqcC5Ybq9kmBmo7vCosU770YF2KqZpU+E/i7/8rhVblx3/PWEjEHOKnH
 LZ+W8JKRz0Jhx62HBHWBEkhj5CuQynCXUn9DjxJoy9xahG/bWRlWSLlKjc4aBiyqTqZovAwW1kV
 FRyTdN6AcygldeBsFFhwEVyp9/w3X5RCsH9EYvveh1dOIHN+80xxdnu35pIEYnv6ExLaUNNDz4E
 RXdFxRBdXOHhP1WSBREgyBEa4WfwPTyzVp8PR42DrEctAvg7Uq8M4UgqKr8Iqb/WBhe4Ilwrg67
 TEponjZ8Oru59jZMeLhjrgQp7+zA9Lyn52Ng/GKrNsuzx3iqORTrvNQZYclmcbRLP72+gbolnkG
 YbFa+x3k=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 7121FA4C25A9;
 Sun, 20 Dec 2026 20:56:52 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39800)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfN1Y-000000003Pc-1UvL;
 Sun, 20 Dec 2026 20:56:52 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Daniel Lang <dalang@gmx.at>
Date: Sun, 20 Dec 2026 20:56:52 +0100
Message-ID: <20261220195652.337665-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/llvm-project: bump version to 23.1.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://discourse.llvm.org/t/llvm-23-1-8-released/93199

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/0303f175cc8bbb8fc695ea01245058e90e2b8c61

test_clang:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3224425408

test_mesa3d:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3224425879


 package/llvm-project/llvm-project.hash | 4 ++--
 package/llvm-project/llvm-project.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/llvm-project/llvm-project.hash b/package/llvm-project/llvm-project.hash
index 429ee5937a..f33f4cee9e 100644
--- a/package/llvm-project/llvm-project.hash
+++ b/package/llvm-project/llvm-project.hash
@@ -1,4 +1,4 @@
-# From https://github.com/llvm/llvm-project/releases/tag/llvmorg-23.1.7
-sha256  dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297de6923c  llvm-project-23.1.7.src.tar.xz
+# From https://github.com/llvm/llvm-project/releases/tag/llvmorg-23.1.8
+sha256  3c29e3e3f31b01df916fabbbf3590bb1901e6e88f96daa1891f9722a33916433  llvm-project-23.1.8.src.tar.xz
 # locally calculated
 sha256  8d85c1057d742e597985c7d4e6320b015a9139385cff4cbae06ffc0ebe89afee  LICENSE.TXT
diff --git a/package/llvm-project/llvm-project.mk b/package/llvm-project/llvm-project.mk
index 394a2ff053..0aec63485d 100644
--- a/package/llvm-project/llvm-project.mk
+++ b/package/llvm-project/llvm-project.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 LLVM_PROJECT_VERSION_MAJOR = 23
-LLVM_PROJECT_VERSION = $(LLVM_PROJECT_VERSION_MAJOR).1.7
+LLVM_PROJECT_VERSION = $(LLVM_PROJECT_VERSION_MAJOR).1.8
 LLVM_PROJECT_SITE = https://github.com/llvm/llvm-project/releases/download/llvmorg-$(LLVM_PROJECT_VERSION)
 LLVM_PROJECT_SOURCE = llvm-project-$(LLVM_VERSION).src.tar.xz
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
