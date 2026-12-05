Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CEE606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ll5PNgrr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=hdYv3OmV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 923FD605E8;
	Sat,  5 Dec 2026 09:24:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_9Lr-4U22jU; Sat,  5 Dec 2026 09:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DB74605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462656;
	b=TP99vkZI9qD0HvZFlZrQmBudjm3AUuiPJzwoYXBwoKJha6u0A41TyqTI/rBD3Ij1onbo
	 m4UUZnFpMuw8dQcrZH3TPTFCuPPeZh7X0UcUzp9DzNuzLP4APU/Ff+r9m9k8k5CjWvORD
	 L6Q1hJNHL5x9+p4lbDy9jeX95Eg/3YCbUeinAkOdXcBkL8KT7GG/cAZvCTBpx7qGsAgn6
	 /CyFoW4j7WYNci7iM3Fe23e5t/i/rdSyPLYOxVagiTOfbAFTlsP4NUvcBOWmmhdruedcv
	 rF2Gg2uq+/KksreR+084FxGC+vSB9Jud7WjFB+GLnoO8aPpRQqjaCVABtd8SWn8oelA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TpuGi1gIk7sY4Rt1LSMMuoeiUN45OhhZ1EjwU+lY5M8=;
	b=NFo3Q2M2pzCl9t5kKqlVgNgVFyvnfC1/bYtdsGRx4eFctBZNYGc0jtSaCoXPImPCLt4N
	 xRy+Z0g8N60UGg7Toa3afHMBipbxIok/hsu9YGX2u1mc1dYINDKeLsK9Z4TDAEWT3Tc+S
	 SqIaWM/g41SzuvWF43Xf2NcCBEGliOtIrra7XAYyGdEGxSPA3R2ig4Mw0a/2QldmzrEjJ
	 EI157MKF/typYtkXlBKYtG//y7hAF86nt8lMLWtudnMVcnJJbCIc+jG6/9rIAnnS7Qf5A
	 uTKc3XPZi6+ziwpNH9d5FNkIZsbyfyFZhu9icbFjotL9BBm0ej9yQmQdCswlvoKJIMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462656;
	bh=TpuGi1gIk7sY4Rt1LSMMuoeiUN45OhhZ1EjwU+lY5M8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ll5PNgrr1NZ5Kjo0c5wNN/T9vWTN3G03RQ9YSdyVOaaiYtChJIKoUnRmwAQ00MgID
	 wkvn2kucSizQC6DrY5H1GpPoGlV95OeF7riijbMnubBZm9+MT6OAJHoZu0Wi8a3dfx
	 bc2Ylfl4UWqRmlICydWaqyOtgYZEd/ejSIB+mjAM61H5lLlbRS6IDeqmhkG+gPp5PR
	 JnEKG7UbVjkz96IBRQuuRhqcJsCsgD0Oh88Wcb+gyZ6HCnpbCX/LUjSNz+19KWuul0
	 7YufkNcM0WC9fEHwYdqZ5QTfqnesIpEZ4mXjemfyPmIU7W4fgBXfP8EInfd8bthBfe
	 L4KWLmNnA6Ltg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2DB74605F9;
	Sat,  5 Dec 2026 09:24:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6724A2C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 516884050E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psAyLAZAk-2c for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:24:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8D80E4043B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=hdYv3OmV
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8D80E4043B
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462651;
 bh=gGWHkWtX2uTUZUU9b3OBJ7wXxu0mFD2DYIb1X3gYpK0=;
 h=From:To:Subject:Date:From;
 b=hdYv3OmVhq+Bs+O3GoU/NIFs3HH39u1rqARLn+XA5CxLdtOOjaKjyZroQIyt4iuw6
 0jdil57vJNkkYE/1eug4hO+nyRQgX84wPkkmUqBTaTmrN6agPXxnORPsx86OC7nkU8
 l5BT2YJSdqsKH5ixp6wpN+JhVWXSKKTaq+nfz6i1u6C0j8UqNdZXz2qAP68huUdtq3
 eM04v1WSFkm0YbEQABctU5jnB/MglHSYM3WKZfhHaQxgTVTslMRunteXDLtGa6UdKg
 4EtafkIKOOJWVs4zlnIwYGuGlF/PQj66X27KhlgDK1oGVFNjOjzhqzp88AFBtlp+7v
 5sESjcY6kZgpA==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 O122QcVCPUlgvv7Bz4YHeq6ZoYyS0AqGsyu+8A4UBjJQyrCQJZY5YZ6ycoiQvH2QAd5+ZM5mnEO
 MaRAYjKmLqheR/juT4MX9PiC5NISagkZLZrqWHK0Zrs668FKMgY2C2zjv5M8iCwnoCE5ySQvIKU
 hpf1ONGCTCuC0oO5kS4xlMor6Gwsz2RXJ9sV1P69JumjtIaivX5gwHUzTEKXN43lq4y+xGncVhH
 gYXW2/JpHJ0a7GbV1D49OtvQffbI3J2cRwcyDpQbXkiRqSHLMB715gtSPz+2rXK8gQsrEeR/rxm
 d8kWq0hc7P5t1SNQW60MKJrRFgqfDsmXaMJiH1Bmamfhg1NMjjQ0LX8OHkd9RswxUNhurjQs6E0
 9xdh+2hSJVlfAxYGGad+7RUvAm5lD04tpGbv6HdOp5HuO+XWftkWHpI8Gq2gXMTTFcoOOeh20Va
 v7HhFfhfdAOne310kLIPKODSS6pafO/wYqeiiPxaIE5yKnmN38k+sg1+mkjNjJO1j3/S1hOI41w
 aWzGTm0vnUDLem+Z70OvsZzq4W2n67MxlV28Yj/udQ0ZpGaCYzhT3GyWbvMMrH+LyKYIeywRnSk
 DrWhGtHnFAeKJGGWxbMnGQPRNgAy8eBT+VsLjvWUoYk=
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 2CB20A4C53AD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 10:24:11 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55896)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZm02-000000005BS-2YGC
 for buildroot@buildroot.org; Sat, 05 Dec 2026 09:24:10 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 10:24:10 +0100
Message-ID: <20261205092410.29131-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/dav1d: bump version to 1.5.5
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://code.videolan.org/videolan/dav1d/-/blob/1.5.5/NEWS

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/77ec1a7f869ebfdb48d3373f16a6ebc931bc45d7

 package/dav1d/dav1d.hash | 4 ++--
 package/dav1d/dav1d.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/dav1d/dav1d.hash b/package/dav1d/dav1d.hash
index 8c1a989c16..789294d8e4 100644
--- a/package/dav1d/dav1d.hash
+++ b/package/dav1d/dav1d.hash
@@ -1,4 +1,4 @@
-# From https://download.videolan.org/pub/videolan/dav1d/1.5.4/dav1d-1.5.4.tar.xz.sha256
-sha256  686616b7c69eb88d44459391ab25cac13b6647a3b288835c5784e71c1514a5c5  dav1d-1.5.4.tar.xz
+# From https://download.videolan.org/pub/videolan/dav1d/1.5.5/dav1d-1.5.5.tar.xz.sha256
+sha256  ca96b1d0ba3f01f55de7231d775892b64994ba061aaeeaaa4f662a390b3abf9e  dav1d-1.5.5.tar.xz
 # Locally computed
 sha256  dd92c3c2247c5651606fc23a5e2d6a1ebc5ace9a3e49cbde0e12f05ad1cb1ee5  COPYING
diff --git a/package/dav1d/dav1d.mk b/package/dav1d/dav1d.mk
index 6808d8a078..c70e50055a 100644
--- a/package/dav1d/dav1d.mk
+++ b/package/dav1d/dav1d.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-DAV1D_VERSION = 1.5.4
+DAV1D_VERSION = 1.5.5
 DAV1D_SOURCE = dav1d-$(DAV1D_VERSION).tar.xz
 DAV1D_SITE = https://download.videolan.org/pub/videolan/dav1d/$(DAV1D_VERSION)
 DAV1D_LICENSE = BSD-2-Clause
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
