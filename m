Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79041606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UWyUKnAV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=gdlL8nke
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BB4560606;
	Sat,  2 Jan 2027 09:34:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WKry25j316BM; Sat,  2 Jan 2027 09:34:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7AE5160613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882462;
	b=nWcxDA/VoTW6Up/s5/5eKv+4kjiU/uXqZFy2+sjyhERggp1+aX6VPuV2Rx+1NQzifkBv
	 Vz2PJxT0FkmeDn5D9wwapPHFOKPCM7Z4RlpAgZTByQGt0+yuVp1i655X+L2LFeAkV587m
	 aHboN8oOrsF3PwAEXwZ+YZLoEqrSnYl4zSLBRbrNPi3iPLSiq65HHyImmu/8ToBa3/VS3
	 VZfIzC2fJFPn6wm71nx+f3dlCd12zbGW/J8x5DHKTzS+m6ZMCvFPZ0Paqt/hixzhgtIW3
	 XlOgtwA1XJHOhFjt1tdrTDpHbH6YXRFHZ0AlWMXm9JkHMdBUEAkA+fZ7dLnIhEQL2xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kCZ8llfBVkVhpD6SDeeHMtvz+y+vmp1ue6XlJim01Bk=;
	b=JTXCvNKr0MBPZ0PvmZa0QEsJWVkJWyl3meFEzHvad9Fv+w8qDXhj6q8gsFtYaAmQa1Ru
	 6tAwZY2RmdoOySK9GjhuvHb5P1zBzfjvqQupLyYwdoqZ3kLWLt5/BAJWw3xDzpD82cDd3
	 S1ePE+gPLgjX7uEmyHa9Irgg7/kB3JK2gbodd489/U7pIwelEBY/K6EjU3ee+iJF6mTeL
	 1s6R1r33kX6Hrhy7oCpNE15TLQg8O2CwsayIbK4sVsY3uxRHeFdeAd6C+JtYsM8wDP/nO
	 MlTKXsEyCn5dZc1PhwdPKvazIFaEBGo4M77DaxMxFDHtvaG2NYTRm7MJTkJg0H2+Chw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=gdlL8nke;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882462;
	bh=kCZ8llfBVkVhpD6SDeeHMtvz+y+vmp1ue6XlJim01Bk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UWyUKnAVdZ/81XpySFZ3+6P4RstK25SudDkHZL6wI8SP/7NDhiq2MyVt8a6saYvIw
	 DrYaXN30PwKjDI/9QeJkt/yZg4+cNA8x1S1PLu/euMsBM4joKeZGPRvcRWOHp8jQdi
	 qKrv5cT8kgDAQ3Oypn4ACT3xwQ/6DkKWjhfeuwlMQnWd+mrJo4e0h0NA39Z6zDCH7W
	 /Gg1GrhVQ9Epbsd/vG1FiXQF6UpVcYZkrbZ/Ad0JX9RZyUwzoFutuj7SR5EreXNMh9
	 IL0+W2vVcb8FFAulTbWzhVL0Tb3C3b9Qld7ZXEtajS9uKgclswVkTCsQSuLAF3XobI
	 KA0NzxILaIs1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7AE5160613;
	Sat,  2 Jan 2027 09:34:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24214106
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:34:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 09FC260613
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E8QzCOMIwyF5 for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:34:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB43760606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=gdlL8nke
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB43760606
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798882456;
 bh=H4yPHZRhxmfVe2UBa5NTuPsKVfOrsQ55I5sDjY69HNg=;
 h=From:To:Subject:Date:From;
 b=gdlL8nkeRqxtzpQxRQQlP5zEm/vGLwDk1NRdOwqLaFt8LFXpameVd3KcBqFMPwMdG
 HTMFt65NDsP73UOX9CMLAM1e37greikC84Gmp/mbQroqHwpzANG9DPuU8ZjIm2olji
 LDeEYjSa0OMAjlXzGL7mxXb5hv88Fi67NDi+3XCpvg7ZzJr/s3fT9A/ZSZiE1Ltx5P
 7I0F1ibTYPdAOIgv2hWjMOyuFy36VjCLoIqpY3kC9ZN4rQqEEEfB3QmLzyqK71trRL
 sBuvBUwWUpTjUpJUUmQRyRt4aW+VnAMKAUN1+KLmTQcSdwA9C/Rcel/e1fUunnzaY/
 z4q9L+RqEMIPQ==
X-KAS-Sym: v3:f51bdf72230551df:aQtbLMutGkoL1aqo/IkHfZQ/Xo0Ds/5vtZIMSAKAMb7JJ
 5u975I9/ycXYuq8Jix+I4/AFN5qE0H5Tem7k4RFdjNhy0jJtMBbdxEWzfuY32bfv10uf9f5xlOk
 hzPKtPYbzkLJJ/TdBfXKIV1yM6Lf3XHNIMorE1ZBbcHViOpMOIYjTAuIzSs9ubRrdub0ceMF5E3
 wVk6crlENrwlfCyYZV2A+gilSVd8iP+HoXKd8v/VIXZnxj5KQsSy+qceUww77N3A5t5N2RMfd/l
 dfdaFlDH229ZBskizFFuEb/1nMoURTMHOVMY1rr+vf03XLWCRNNb1xX7Vui2UVkqWqaKdgkw==:
 P/RgxXLn40aowKJGtuGz0L/vjv9UOwOYh55qq+uzh7OWH++AyBYMFf3H4c30bQIXtNsp1Zpgfy4
 4ZhAQuBhmIksvBswEKlB9qUxM/UeOB++LXHWndUq3+ibDjkwSZdknM7M3gVWbReHFFlyvbQwDVc
 2B6WBA7onBvfSmXKksLRdfqYS2Jqz9qYLDDrgXnSsUIp3YJaYS7p/YcEYVNExii80+80fXYFvVA
 1CDw/cF1A8TU6Y1K2j1/RtoovcEDBEi7IXkxysX8iNwq4BrYGlzjIZzF7SB1PIe+sr2hTCm92xC
 +mQoB4YCCUcUvFt44kuV8FNkkXNdgwEaa/zmvTH93hgddyIOZZrGqKbQ0eXI1yU//qFsEVRhyaC
 QzCnBMXzEt7OsVjiSlPbAoZMRFBUZUrLEqP3eW5ACM5T/sXD2EUP1ufFgsCRq5rNBTND5doK3zx
 TXQPKLuJ0kJ4mod4ioRHTVTqsolhE8PQytBFv3350H9siKpmlh/ybqVxkCNj8h+NaOCzO8/c2bT
 xq1MdlXpSgX17mYr4apDeFNX9BtjKYFKxJNH5XwdE9Bu5TJUFU8aCXqHmualibaMOv0JzlqlF+J
 0UW37lVAJcap9RQhfNf32l8DedgTYrwlXjxJHtjuhfSm
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 89E87A4C17CB
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 10:34:16 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:58148)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvVA-000000002AR-17y5
 for buildroot@buildroot.org; Sat, 02 Jan 2027 10:34:16 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 10:34:16 +0100
Message-ID: <20270102093416.39235-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/1] package/pure-ftpd: bump version to 1.0.55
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/jedisct1/pure-ftpd/blob/1.0.55/ChangeLog

Updated license hash due to copyright year bump:
https://github.com/jedisct1/pure-ftpd/commit/0267eb1d6588e1da833202b194d7362ca7e43baa

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/a11f4a764ba167066bcd761546bd684aac1f7aed

 package/pure-ftpd/pure-ftpd.hash | 4 ++--
 package/pure-ftpd/pure-ftpd.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/pure-ftpd/pure-ftpd.hash b/package/pure-ftpd/pure-ftpd.hash
index dfda62f0c1..ac669e7186 100644
--- a/package/pure-ftpd/pure-ftpd.hash
+++ b/package/pure-ftpd/pure-ftpd.hash
@@ -1,3 +1,3 @@
 # Locally calculated after checking pgp signature
-sha256  c2bef41f9635c3a87efd65f089c16ca5df9fd02db199d9fdcf12b206b93d41a6  pure-ftpd-1.0.54.tar.bz2
-sha256  b0bc52c61f9265bc00c509bd40dab60950371166b59416a1484bf226f480796e  COPYING
+sha256  3f0fbb8ca02361a6fa47c71dfb4444865b6141f5e559afa1b1b740f1cdce2952  pure-ftpd-1.0.55.tar.bz2
+sha256  eea296e8bff3f5a71096a242f68fae47c45a91aebf95367cec8dc82176898e40  COPYING
diff --git a/package/pure-ftpd/pure-ftpd.mk b/package/pure-ftpd/pure-ftpd.mk
index daf8e6eda8..917336782e 100644
--- a/package/pure-ftpd/pure-ftpd.mk
+++ b/package/pure-ftpd/pure-ftpd.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PURE_FTPD_VERSION = 1.0.54
+PURE_FTPD_VERSION = 1.0.55
 PURE_FTPD_SITE = https://download.pureftpd.org/pub/pure-ftpd/releases
 PURE_FTPD_SOURCE = pure-ftpd-$(PURE_FTPD_VERSION).tar.bz2
 PURE_FTPD_LICENSE = ISC
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
