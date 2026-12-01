Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9D1606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JDxe9CDA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ap+hWx2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B68C607FC;
	Tue,  1 Dec 2026 00:20:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1VdOMZMpFA3Z; Tue,  1 Dec 2026 00:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27C52607FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084457;
	b=BSW5qae22MGz8eHgfrd3dEoxG2pd8+BPb7Fd5LZ2+nlsHYOTCoZec0VU+9WRCO3orOMf
	 4VDCtM64ipVNdbqQRfkZjPBaBFXaqaPKRBu5GxSZGfgu0p02AjXUmynrfKa4sj1q7dPI5
	 oVHUvqP8J4H9du/hPDeQULlsunHjxUW7N3U9P9hk5zvYdEsOnNOuwD1Qxo62TGtCPv3GI
	 VqoHJrDAulYkmm5ecWMfVa8w5VkoQdAEfsMN4475iZVRa5QlV2dp1Zd2XQuSendykhlzz
	 EPUMIKfWSios3qi4T2K1/JHioD1R98dAxNjkdkbqdXmYPFaLj5tH1g55UA7vTvt/5Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nFcvTiK3HgfOO563pHAiCizMbGjOLOtGJabw6KKsUJQ=;
	b=sHQmHxGqwJTKVJs9BP/Mp7yifzAHJj76UltGt0tcQxLCNe+7e6dGC9tatBCRV1CfTe65
	 8RZ3mHsBsLln5e8+9X0/R0LRdlQnot/MFmFDibK9cT53IVdCdC2bp+y0tCwgQqvnFdqDt
	 K5KrM12u3jtQ3sRhbU82XkQipdnhtn/i9rdUM9abcS3NyIItbg4Fsil2YgQcK1z4AZavW
	 iBpzltRhGt3dU0mpFJoYeWJaORwsWvn8vHeam/+IOynDr0bvRoUkDRkpaXWoDIVDznRnM
	 8dJ/x+PBx8X+ALhRocxJ/H08FHUiieiMOn8j45oe8GzNGo4oft2tkhLO/4wu3ytoL/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084457;
	bh=nFcvTiK3HgfOO563pHAiCizMbGjOLOtGJabw6KKsUJQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=JDxe9CDAzdTDGJoENe2c+3r1I7FWbhyqr+2QIo23XMWv/5x9/UizZAqpwpaoBlnbz
	 ZqkOPCxLEF2s9F8nmoC+6bTn3m+vHPl8WAwEiSrO1izT3nyY8pP/GJia6XG7Qjl/jN
	 vJ3PyZ7QLPM28fFIm/Q2YBUCFL/U9T+GDckapQsoJOEUsBRMuL/hdIaWhF1qCjY62g
	 7Hhf5VHFOPVptltnW+oiJeAKPYm4ur4ihODK+Ft43nyr93aAiUB4O3Y+hGeci5Tsnl
	 ZTimqXXp/rlYj5fJTxk9emh+hGLRD5Y8HqadxS0CnP0hyHzJgNbD8NDfZAq7SmR1Gj
	 xTY4DOW6fXFpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27C52607FE;
	Tue,  1 Dec 2026 00:20:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A0B81325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9248D40791
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2N-urkUF0Hpf for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B37CC4076A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0ap+hWx2
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B37CC4076A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:53 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71b47eede22so6463964eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084452; x=1796689252; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ir6Ifkrsg2eV8OJhbfIGavHuR+K5AKQVuLKTzczHUWQ=;
 b=0ap+hWx23mbEVE2UduBqwzBYvzfRDKHjFWTCtbq9iii8M0PNjuGMYTuQBnUge3fV6K
 m5juc0j/gYlYe4mYwbt+GDzIatG2OzPUZqMHuGQk9bNwwXy5Wjq62YJi3UfeLSQIycem
 1+g2dCD2o4bbTd9g4u54eOZvSUJKNApJdnAhVi28gmXm8lT5Mska5aqNiJZRSpOwuirx
 VXiioiX8WOEmaOx+WXq4/nn7KJ12P+Z65JVwIeyf7oAkiy93acd4DkoEKyali1Vq+Pfn
 ZsL/IH626Bs7ibbwIbS7vEne8UBhqne7l5ckur9wKXviUlR0lt8oJg2fm4oil99pCZYu
 m6Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084452; x=1796689252;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ir6Ifkrsg2eV8OJhbfIGavHuR+K5AKQVuLKTzczHUWQ=;
 b=LKmtS6QDuMHzL07REN4Uy8kYDPaDfqhU7aR+noEhQS6VF2VUb8h7t00258raVj6QzQ
 XozhghjAuLs2A2oQq3DJjSDTjG8B6YudjGZIMW7+GVC1ibNau/SNAiGbGdn0GZpe13fU
 2r5syJD5xTknlzAOJK7WEfj7fGrQKluZzaxGd0AjLhRcJCEHA5BD0GNdonICGlUrR/up
 VPIR26ucmH+w0fhNFjM1CdrWXHw3SX71uO0LgKt8LkPwn15aCJk/aDi/UNhqwZIfTa7y
 qKuQkTAERJT55N8RwrhEm5lJ33lHyBXnAgPqDYUfuzvu8xZ+XJU4899QSB5G11ExECWf
 SXfA==
X-Gm-Message-State: APuU4Z8wkSW9uyAV3OJiaUwYSyPJwkuYHdsAK7b+85wL208pw0DN3QBU
 CJIG0ETmUpnaap6OMlx8Kdy0nx1bvL6n+qNuMnMvl/ykXtMd49RofqXcLdoZ2mZh
X-Gm-Gg: AZFdTZfA1/o3ufBfb0TQ7w8nkvarrp1j10ULBDwPY083zwJFc4LAoo7xysP1PwD7V6/
 io5fRlHNYpsdy779XIgcR8ydFTKpKEHLiCv6xYG5PGP71WU/2JznonZ2GM0zs219ixNVDqBfpGa
 MCWJjKmHrpmYI4PRypzNGyumJ6KxxihWkXJCuUTOSKpaxXw7yxef9NNPGZSXxRArzEqInmvXvXo
 jzSGWQ71Ihs7mae4R8BKrTC9PgyLr2EEg8PwcZFV069cQkvSiWGqXzi6NuZpGaStFWI0y/D+as8
 /VqAG4Anx80t3TyxcWjGF4SK/O0Vg1TxTgA1f2URocF3N1dRMd0/JYAfoJE3KTJgUSAJwEHSWeC
 2RfCanIWd7hdZ++1MOuwvceTduWlHmIvlWYeVLU62LoDLEYJp3tLzqsrsqqfoE1YcjZl4SykJyi
 FGaERetxZQA8/qfpxFcUbQlheLOrM2AyypVD4cFx4twwrp0c8gZfCjb8qn3Gra0F0g/S2aGgD4b
 ZypSS7Nn49IxJStWi53vKzrmnLLPq0S/dwNTauL+fKQXFMCk9wRVUPWmFJ8ddvo9XE2neUlryud
 l6zNTXCqPnJk3Y3ay9ZtbNGnPYhNbF/2SxCLhID4uBByi/EZOwiKOvDyrsw6iYR3t1F99shsjd+
 AZo8lP+6d1afqXO6gx4CH7zEqpdybhHdUDZx0iJdthNXmsK//x1dWZBWgOL0f7Phh8k/0le/L8C
 QlbLSZhy4IVEdLZO0gLIStR31cM1WgJ55ZtbrlDHaO16H036d9Eto6UQFfRG63GmlAWCaFVMWyR
 KmqlQRgo4nARneLdysZIqX1kw==
X-Received: by 2002:a05:6820:c2d4:20b0:6f7:e193:831b with SMTP id
 006d021491bc7-71b3947af03mr22103093eaf.39.1796084452531; 
 Mon, 30 Nov 2026 16:20:52 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:11 -0700
Message-ID: <20261201002025.1461003-15-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-wcwidth: bump to version 0.9.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-wcwidth/python-wcwidth.hash | 4 ++--
 package/python-wcwidth/python-wcwidth.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-wcwidth/python-wcwidth.hash b/package/python-wcwidth/python-wcwidth.hash
index b35c57931e..4e59f034b7 100644
--- a/package/python-wcwidth/python-wcwidth.hash
+++ b/package/python-wcwidth/python-wcwidth.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/wcwidth/json
-md5  51b77cd684d54bb58d330043f428987e  wcwidth-0.9.4.tar.gz
-sha256  fd8d57d3cdfe570e3265c8fab1885c24e34ef40889c0759c0c304a19e9835954  wcwidth-0.9.4.tar.gz
+md5  8b227a594c8e3415ec78724283c74bb8  wcwidth-0.9.5.tar.gz
+sha256  713534e2ecb16e0fc39f19e0a5dda997da76d010953e9e8f803e7971f8accd80  wcwidth-0.9.5.tar.gz
 # Locally computed sha256 checksums
 sha256  70b98a95a2144eb70af8017fa8c6d95ce247e40867436e8bc649e137fe13d21a  LICENSE
diff --git a/package/python-wcwidth/python-wcwidth.mk b/package/python-wcwidth/python-wcwidth.mk
index b0e828604e..08accfb2ad 100644
--- a/package/python-wcwidth/python-wcwidth.mk
+++ b/package/python-wcwidth/python-wcwidth.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_WCWIDTH_VERSION = 0.9.4
+PYTHON_WCWIDTH_VERSION = 0.9.5
 PYTHON_WCWIDTH_SOURCE = wcwidth-$(PYTHON_WCWIDTH_VERSION).tar.gz
-PYTHON_WCWIDTH_SITE = https://files.pythonhosted.org/packages/ea/01/e5ac23733628a6bbb91913a765fcf55ee8070d8d991bc88fdaaf805052c7
+PYTHON_WCWIDTH_SITE = https://files.pythonhosted.org/packages/8e/da/d59374b2c893ae70a41fdb064637ccef218f25df8c67e5431a96708235d9
 PYTHON_WCWIDTH_SETUP_TYPE = setuptools
 PYTHON_WCWIDTH_LICENSE = MIT
 PYTHON_WCWIDTH_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
