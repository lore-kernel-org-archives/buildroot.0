Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DFF606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 12:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O31LCe9Z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=cN2HSVDq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12B2E80A76;
	Sat,  2 Jan 2027 12:20:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ncD3tSvbcyFA; Sat,  2 Jan 2027 12:20:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B84B0807BE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798892417;
	b=e4zE9lFpntLMK8FpvLycZ4/ccQ4r5XE/+mFdsntSZa+gxvw+hl5sxG3NVXxTAsBaF1vl
	 TNt5ExMerCg4jxVhvbKMM5RJqfKaI9h+ijxdfUKfwXc/I15G7OjkG2n1SaqF9NRRB54AW
	 8d0vIeC3+HUzzSzh6LZ5jJ9VPTcCFjawJNIH2UAwZrokSkDvEFE7WKZ1zxV1czQVcfNC1
	 BH7mGorCe6IeaA3x0sxtYdHiEu42/D1I9MjR+RLIz0FtXJb05QxNFuW+ahqFILfGFP2AE
	 vECrS1kT8Sz4+s8V3H2FpO1xjLm5pLQinUEF2A+VkJ3Vl5qP2KtY28Y+VO6RYxC6Tpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798892417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vhr+qxbN2ZMqM6rzpyOdpK0p62uJh5x9kmVHAc9pR00=;
	b=N9dQviPWseREmXXdd7ljY4NvDtPXEtOBIAKFQD2kOlJIWey2lTO6kZx1MLy4t6ZTP2XX
	 gcvww2ZPMhe4IK/g+y4X1aj6cvkS8ABqqPDHTJWlSmJkq/86VVbe7cDrqG2ktjsCdHfFA
	 tVpncW3TpVl3DjqbFv/fgwk0r8UiP0xHDMoAznykhiuGixTEtYzoHevHHjiMXv7qt+Bj4
	 13k/ebOPadIc28nxQje2xbvS1+xCwQxNk7Kzrwbx/EKiiebO0FffZ31VfQvwSBoR83pvI
	 hzAoU/Hg40Kx/N8zoSPwC7I7ZAGDASqP8rTxI5w/XTLPAiSPQW+zm2ORwIeFMhkbMxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798892417;
	bh=Vhr+qxbN2ZMqM6rzpyOdpK0p62uJh5x9kmVHAc9pR00=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O31LCe9ZMCLCacUFrKcW6FmaV3E40hUKINjAM5bgbM7Uft+MDf9MwBJKjGfoe5C37
	 UU3Z0gMMT7bHzf63KVnYVT028t+LvkGmtU+61bTVy2iZt32NQx6q1pbzRwFmdtK5VR
	 0CvXVD52AxtP3Ut4GbewHilhjDhDwDAtBmK8BQImjHOtMbiqOVlPY9ZoMXcRrc91y4
	 8nVfnz1DAP/vq/7dJKhD593uQSYrc5P0ojolgqBtHAQl091uh9DW+sX+b1dBeV4uB2
	 mLy5gP9FJkY+hm/sQQx9b/UVrnyflvfPeN+6EWotBPY7hSCgvCedNLVUdfVOEgv8oB
	 9qdFjNo7JAx1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B84B0807BE;
	Sat,  2 Jan 2027 12:20:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C8602DC
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 12:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01EC860613
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 12:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LOIcwzjskbKb for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 12:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B66F760611
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=cN2HSVDq
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B66F760611
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 12:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798892410;
 bh=6e67q8GuVHnqQ7VrONVnbm0NdSvPsfNJjfd9nJrIi2I=;
 h=From:To:Subject:Date:From;
 b=cN2HSVDqefTDeH5+3fs62yXlJ9hT2p57bQ8C32z55WAb5h5HMPHoC2Mj34UCJdveT
 V14FEiFjciXG/0d7VJn5Kn6uIF9hEe9kQ2faZFFsROYezyyuGmDybc3CohohKt7dg6
 Opz5JlnG4q1+pb6sYm08rIWzO5JJldfGUIhCSSfRoH1Nx7XVrtBkD4LoZrjjYjM7rW
 YHlxJLP7c+2pc3sJKuEJvsEFWHAFL4ZV1bXQZFuh2hFAnA0kGVpH+Fs6HPBSpA8xQ2
 2hcjGgvbpoG3EqJJWOYpMZadSxZ4Tf9zmN9P9oaT4qjm1CeRv/J3vkr8lAL75e23by
 YNJjNRTtHwDAQ==
X-KAS-Sym: v3:f51bdf72230551df:GeEVrwf4dVtwLPKgJxvVNQQvHyaFXDo/jrTsIxVX+X6ke
 +BUdG2IiSvJgu6dcBWBIJ85EfBJZwj+9xzSbl4Y1WWpO+TOoM7RJxJeKQrBkGRqAM4xtZ0D75H1
 ivAu74qGSvYs0XMDq9uNL8T88KDIfAsAHFmvRogqydAajt0o+DDfQ9pC9XXLoomL+gfAYpC2LZL
 9Mw7jMlGmciNuWt2akZ9z+htX3e2IDCz8NfyOgAH8CHSrX+Kt8bGor7H6mvBXEvBMVFKjoUjiqs
 2x/RFg93zCJ2Hnq3CSpG8lszUTWOtJJKQScewCOCWi2vrVllDAf8FIfpMxZGxf1RGvds9o0g==:
 aRm/j2/+fhQCqJa68JzjHDE5jmJx45bD9go/pUf+NGalUL0mt7M5YpWzYtX5l8XmvSZ9Iv3LvlX
 hiqz4WHN/vDr3RosZ6s3Q06v3JXhk/eZekg5T9TQdCuzQlcrhR8IiIxy8vlDZ5SXZejGjHKP2zf
 FWiNM7sGkcP+lutUXv6Ckani0tIYOPvEd0xJWZbMIEq0LaXEIVw8/FBRUTds8UK2QYi8dB3jMCT
 DF++53h2Au8lZuYg6t+e6rXdpgn3eogWtX7abIhWkbDP5kTo8h8iLV5eoStQn+XGpQKqVUqDFQM
 FIOYL4jLdyQUykltYY0V4Wk2dXQtMCbfu9YHgNZemQy9n6EzYUdxhvdG0NS0StXWvfFwYQA3iWO
 Zk/2Z/mVcemBkoTGq0UcJwHEuA9jmaqpNXZ2akO5Amz4chfmoNel/Fc1b3QyPxWCF62lcxjV1x+
 nP94Xv/TK1+khAE5UINQKvWCzroabDmc6z2MLkNqYvAI/5fMjJovx3kKT+JsDOi8B8h61WtlJPW
 xBiKxOIF9vq2G0YUkxNOqcU4hNgFa0UGiiHrZUg7V8V9f14blEkBXGU4hM67TxbuZd7KpHcAUSd
 q/dE4Mfxjvx2Th9RK2BQpfOWqOkhdjMBK+qrTIvJwhR3uw==
Received: from fli4l.lan.fli4l (p5b3a08fa.dip0.t-ipconnect.de [91.58.8.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id EA37BA4C2E96
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 13:20:09 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39198)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjy5h-000000003Ub-0c4V
 for buildroot@buildroot.org; Sat, 02 Jan 2027 13:20:09 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 13:20:09 +0100
Message-ID: <20270102122009.1425867-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/freetype: security bump version to
 2.15.0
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

https://sourceforge.net/projects/freetype/files/freetype2/2.15.0/

Fixes CVE-2026-95512.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/553b3b4cab3c083f5df77d4a1cd0c6a21d2b1d72

 package/freetype/freetype.hash | 6 +++---
 package/freetype/freetype.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/freetype/freetype.hash b/package/freetype/freetype.hash
index 9bd01d3ad6..a2bc457a57 100644
--- a/package/freetype/freetype.hash
+++ b/package/freetype/freetype.hash
@@ -1,6 +1,6 @@
-# From https://sourceforge.net/projects/freetype/files/freetype2/2.14.3/
-sha1  62e26b89a057ad4f1e28af977945d5c1975a8e67  freetype-2.14.3.tar.xz
-sha256  36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f  freetype-2.14.3.tar.xz
+# From https://sourceforge.net/projects/freetype/files/freetype2/2.15.0/
+sha1  1cddd9a66c8ce2972c20890c07b7a75231c21787  freetype-2.15.0.tar.xz
+sha256  93cd47eb719c325107f2d3cf087d06299e944c3b48a40b55537302304dea1dd5  freetype-2.15.0.tar.xz
 
 # Locally calculated
 sha256  bd36c8b474855fa294c2ec5c184544478ef3720aad37d65a6296a4f264fd2d3b  LICENSE.TXT
diff --git a/package/freetype/freetype.mk b/package/freetype/freetype.mk
index 634d9107fe..0e03b60edd 100644
--- a/package/freetype/freetype.mk
+++ b/package/freetype/freetype.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FREETYPE_VERSION = 2.14.3
+FREETYPE_VERSION = 2.15.0
 FREETYPE_SOURCE = freetype-$(FREETYPE_VERSION).tar.xz
 FREETYPE_SITE = https://download.savannah.gnu.org/releases/freetype
 FREETYPE_INSTALL_STAGING = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
