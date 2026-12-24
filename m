Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE36606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c3tmhMQ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FSInk0pj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3496140B2C;
	Thu, 24 Dec 2026 08:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jqHb6znANd0O; Thu, 24 Dec 2026 08:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C225B40C42
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102490;
	b=n1H0zuvoAvynluTpZvZ7ZdevjwykKXbHQd5ineyCYmnCVibWnRF+cowB22OdEWaNeLJd
	 O4F7BA6tnSkcJ6+39x15v5WlurMTlxeq0TFSZt80NSmSDnOap9jL+sL1GgB/ptEX0UpgC
	 Ygbfg0PuczbLdUljWNpDhOFA+bgmaeYIKJHtfDeKqlEffFPwekX7ZeORcbinx3yX7n/Vf
	 wkIWULhwzIqbBgUzjFBZUDy+0Y/c2/XGlKt/7JEMObRvdyDnA7ritNLPqhFPSwk4udFZa
	 G9OjvTpj9SbTE/iKVzxYFt+SeRqGNQR09QXMqFgdqhIIv9DJ+ojKIful+6EPokXBfNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=y99j8FhPSQ80uOG4Nyv0fJGPUaneCNFQRYRL+uFBlhc=;
	b=tZuPpbG2pLTKstLqjJX2y7ZKcrOajMpfZyr6kVN317ugEVul4hJhLSJ4dNwNcXx48Hhd
	 /viePdgpEjfVPUP9aXFGNCFsMZCR/Co3vqtQXjsOLGrAOrvPVZdMfNU9J79gTYf61mK3e
	 Fxy33e/nN03YiigZMq/fK+egXiR7f0w8UoYNHIUPeTQ0nT72PFE5/zR4VQgkfGDQXWaeT
	 zHvWuOtaZKEOB/gF+88F1D15xmAtD53jp+budD4GFqFgSq1CnrJra4PkbBn/z3QlK194R
	 3KRW87huNd1UCC/Lni+yJB2ISsRVLp1mzq5hfqFRpyfqUw8aOy+K1es22IgBwXBxg+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102490;
	bh=y99j8FhPSQ80uOG4Nyv0fJGPUaneCNFQRYRL+uFBlhc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c3tmhMQ8o1b8Up+Hd2uuB6QzQzYNouCdprfNhQyi6nqh6HA6GS9FLAjwNpGPoD+g7
	 RWe8l8+XTCUoXdcnddx4A6TqdqqyZ4pcpjDZYkboNn0tA9Nk1nFyxkB+I2bvJ1OXLJ
	 IRJvywPwkfVncUV3wGLVT4UleGujJfGf9n/ucPdFBshtnUvdGUPrNyx/4PTubrpGwb
	 T2Wby1O0j/nadDtg/+VINPHG8kO0m4/i65Keg9aeXFlUxQVpzXZ4cdfj0XVIFwVpxp
	 uDp1bIxO6OuH+EdbXSvqeLUSfsdK+4qvNRuRNeR33sbGCnT9gYoiEXc7obyfcM11YX
	 qda1VMtuP9bYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C225B40C42;
	Thu, 24 Dec 2026 08:54:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1286F2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC13D400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhzw71_9q5Au for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3DF3E4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=FSInk0pj
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DF3E4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id geawxK39piOfWgeaxx7N9k; Thu, 24 Dec 2026 09:54:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102483; bh=vE8VimqzC6rgtuzbq0ujRODVZ65N9YbXY6XWr4Qvbhw=;
 h=From:To:Subject:Date:MIME-Version;
 b=FSInk0pj3wb58z9ayu9W5hrNq0LSv7gQmRSz03OJDCFonMstNphOTHXgRIWm58mzj
 xYPeaMkaNJc4ehfacdZdtpa94hIPxaCI+3qyD4fXdZMAqXI+MPmS2WkVi0GfqI3f3/
 +LDZI10/XJborJ5GqFGVKjpvjyhsxh0mFryYsb6NMkvebp2bjGsxAXsU28rsuXrMOl
 NjSsCfR9JjWAmjdVrBGLaL5DV7CFjoodhEolk9i0Blh37dobAFhIo3yG9hgqbSwsnb
 zN701K91xXLJPbVCG7mON0en16otgD2ugwlT8uZuDx7QxawJLC2eWFb1C01eFJJXM3
 guhu3kAyK+H/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Denis Bodor <lefinnois@lefinnois.net>, Michael Vetter <jubalh@iodoru.org>
Date: Thu, 24 Dec 2026 09:54:37 +0100
Message-ID: <fff2a909303c19ab5de34fd7eadd9ec9b2481785.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGMMYJ4R6t11uC/sCzU52Y6HbT1oPR6saZSO/MXneU0FQviwfp0E/IaTfkh0fAfYfuWvDSU6JVdTF5piC9u2JKdabjw9PIp9z5xZcT9agw6GQ/mtHrTF
 R5hLOwLolEDF8EIXmyfJESXJrBy1r5nPqTAiWnvW9zaUi+biq39eFIdkROGuSuDw8g2IStC2IZ2x4J9+G2JHAi1ng7AEiRJVCZfen5e98woT4bPopzzDdDv7
 kBa7rG3pzHOQZssmfUGruA17yEPP9jeB6YUcJYAwvuR41gtG3zrieZAM5y74cI60
Subject: [Buildroot] [PATCH 02/10] package/libstrophe: handle optional zlib
 dependency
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 0.13.0 libstrophe checks for zlib by default for XMPP
stream compression. If no other dependency has installed zlib by the
time configure runs, it fails with "zlib not found".

Enable compression and add the dependency when zlib is selected, and
disable it otherwise.

Fixes:
https://autobuild.buildroot.org/results/8e0e0d52d7d871b0fb3616c0416570874da79df1

Fixes: e4b9ed4792cf ("package/libstrophe: bump to version 0.13.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libstrophe/libstrophe.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/libstrophe/libstrophe.mk b/package/libstrophe/libstrophe.mk
index 85e8753f2b..1726841f24 100644
--- a/package/libstrophe/libstrophe.mk
+++ b/package/libstrophe/libstrophe.mk
@@ -36,4 +36,11 @@ LIBSTROPHE_CONF_OPTS += --with-gnutls --without-tls
 LIBSTROPHE_DEPENDENCIES += gnutls
 endif
 
+ifeq ($(BR2_PACKAGE_ZLIB),y)
+LIBSTROPHE_CONF_OPTS += --enable-zlib
+LIBSTROPHE_DEPENDENCIES += zlib
+else
+LIBSTROPHE_CONF_OPTS += --disable-zlib
+endif
+
 $(eval $(autotools-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
