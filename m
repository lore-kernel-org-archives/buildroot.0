Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCAF606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 17:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VUnxcOI+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=FPShKcg5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB4A940505;
	Mon, 14 Dec 2026 17:08:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KZvadT5nTLwX; Mon, 14 Dec 2026 17:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59F72404C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268089;
	b=NO+0UEyb0PJ/9jVWrn4SHEI9IZ9a7plODcY2M5zNmiMhlecytw+HUJbPK6rWnHBWj9NK
	 EjHDJLz7saKqx+4aYYX/YiKCfhv+2y2qpnLZ/WljMZ3xYyWdEzk8m3lf+9kHw9cbr7bVo
	 CQ9tl0PRgHkhFPmPrSP7eiDxc+lV/Rah6gaDk6hYEf0PCdXmvKyNmcghPkfG1TMnoiDtQ
	 qXpx1r07AY2U1Nr+pKacETz5DCGU72ir1UI4hhCZoBOrKghM13X3Yco8ZSyS+yAf6UWHh
	 /5/JqV37P3WIBBXWvVrHpTVabPBR2Kk/biWr/8Ps9WpC+3YQFqxBy/uJVCteIOVpXnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yV5ubDG13P53Wizt7lEbx30PMCwvVN49IfmX5yNm8Fw=;
	b=k5C6rCCsKmdSOmaCElfQGGPGULF7XpuV2NSWeRGzzS7/Nxt+4Lr/BmmLJxg740d/8OcD
	 1T1/kRGNEyJFpt9VSr8flgFI/pB69Zfrw5ojQg3UMavJwcruSAohDhKqxcvWjMDWq6fXx
	 1XUwPt2mV+E+FVhfqmFbcm7+j8IFvOuKgcrc2J4e0AMmyr6Sq2npXTFsIwvmbA+LnqI2V
	 jmYoVjvG5dxaFyWn1idz8UxavWEia/0WhEsDZSOn8jfE7pyhoVVa6SrqyculW45AP767k
	 m3wP7SYWIIzYYiElvQJYT6zM0fRh/zYj1ppT6RqBtnU6CGOlmYjvIVesDk7EAifHtEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797268089;
	bh=yV5ubDG13P53Wizt7lEbx30PMCwvVN49IfmX5yNm8Fw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VUnxcOI+EDWeNBhONfw+a924ZFaO+oEiytfdGxzSWS2fjE1Qq+qEc53v5XQzmCGLi
	 Y7gnILEkeVTHfEfmxY4rB+n4X/vkHa53v50xLqoRqSLiBQOm12Lf0QRkbII7L/CLlt
	 P+zz4ois3kH1RcaPxpdCqurOX2YriZXGThTD9sIQyO7yCbvcaezPFXDylTt7gDspQI
	 m8BWIq/ak1085CNcKFLD55l72vqDp3U82SeQCMTSgqrmYVZyYbiYXKdKfvXjpLwCSH
	 njSxpZpBmN9sgau93dbWWbRChqltphOL4vPNxXn4/kEEJ9zvCglFID7K7/SaBYtQZK
	 1s5hyB3yA6uFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 59F72404C9;
	Mon, 14 Dec 2026 17:08:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 706811BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:08:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 621D040132
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:08:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z5__PNnsoosL for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 17:08:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 96ED740076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=FPShKcg5
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 96ED740076
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 17:08:05 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=FPShKcg5Y4o3ApkSNyrtjtsEXujTsxRtHMnW7RQe2Sh4JMruY0RevjTbba8OjBEx+n6SVGRWkcAIl9dC5Sv2YAS8CrjqpCQb5bawYULM6OB/8QwcY7pSbuY5axinwtXQwsgvj8MK4GTMugbLE9fkyz+R4W6o9WXR1NQ85K7YlhV/znos5a0TvwzbA2j0WOzliPK2YW5+UoRFiulXBh+PY81wvlrXEHPEfZqyHVuJCcdL3SlTgh4unBiJf99Fr2KtB26ZsIj+/spH9NQkTU2UC00UKVZVZt6olpRxgJos/6BbXiZvtKPwRji8/bltJySXJVCaLjUpb21b2TbbKCW0IA==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=8nqgSwoLvgFmM4QW2Hu1SXwT70Sa8asSjxzropmTQwI=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1177685024; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 17:08:03 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xd9Ws-00000003bk2-36RN;
 Mon, 14 Dec 2026 18:08:02 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 18:08:00 +0100
Message-ID: <20261214170801.860050-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/mtools: security bump to version 4.0.50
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

Fixes the following security issue:

CVE-2026-118384: GNU mtools before 4.0.50 has an out-of-bounds write in
parse_vses in vfat.c.
https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00002.html

For more details, see the announcement:
https://lists.gnu.org/archive/html/info-mtools/2026-10/msg00001.html

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/mtools/mtools.hash | 2 +-
 package/mtools/mtools.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mtools/mtools.hash b/package/mtools/mtools.hash
index 13f34ce044..5c608b11f9 100644
--- a/package/mtools/mtools.hash
+++ b/package/mtools/mtools.hash
@@ -1,5 +1,5 @@
 # Locally calculated after checking pgp signature
-sha256  76dfea98d923dfc9806ce34bd1786aa9b5a39d70f56f26c0670a348c664f1d2a  mtools-4.0.49.tar.lz
+sha256  6adccaf371081efb6cf2fe687c88746c0978bafeb9deed5c2b03992704a1a6ab  mtools-4.0.50.tar.lz
 
 # Locally calculated
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/mtools/mtools.mk b/package/mtools/mtools.mk
index d4923a46e5..a9c1852076 100644
--- a/package/mtools/mtools.mk
+++ b/package/mtools/mtools.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-MTOOLS_VERSION = 4.0.49
+MTOOLS_VERSION = 4.0.50
 MTOOLS_SOURCE = mtools-$(MTOOLS_VERSION).tar.lz
 MTOOLS_SITE = $(BR2_GNU_MIRROR)/mtools
 MTOOLS_LICENSE = GPL-3.0+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
