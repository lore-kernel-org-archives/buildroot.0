Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06582606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Dznz/s/K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kYuNtIIx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B4F6140D89;
	Thu, 24 Dec 2026 08:55:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iYsHDVKZ1ZRJ; Thu, 24 Dec 2026 08:55:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 45B2540B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102505;
	b=oH6cggWkjTBu8DxM9f3/054el3dC4gpxZJc/boSgj7DMdqnXImRcT9AR5Xe+8o+tZ1ag
	 /SJT75Gc8eWpnae8umFt2l8cQQ+V0R3NsNDUikMCdtt0HqFFzfLwkHtkXiXzkI7l40sbp
	 vJDY8QiB1roudNr7QdQCmOGrhdXF7vBqst1AuOVKGKKD8F+4c4r25J4ly9gYMWtzabTc6
	 V9CEORmD81auiYdCKUygB+y53iZysLwI83si1AUCsSC0YWcGs7JtBRZOMDP6tmz9YTDRp
	 zMvFqso9L2RqTFXifhk47suQBfLs/i/g9npegfNfMbXYicu3PN4huf0xR+oSm7qa4bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102505;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SIRkN1WuYjo1Nq/1rZpBelTJ/kOIpBVhXCUEwRPFSGM=;
	b=P7HxPjPY542cIMMcw+NFT9qHtuM+0N/PwLmFXfGzCq56W4RCgW9npoLDcQeUsfaHZJqb
	 fWWSjPoWt1unVpcYDtJ5sz+ueC7V6Xqf9m+qxvJeTbG8AwhMQjhQVu6KuLqtoHhXUGosH
	 nJal3HR2whMjPhtlA5/+9xpHCTpmutfBvDxraD2oMI47p0BJbM35XFoy1hr7pGNfqoS8T
	 7cAbcjPfr97DF8vf4D++Iz9CR+ho7Sz9D7ShZvygFGwS0oxM3aX2FFDYbdGY5ueE+8JhZ
	 uD1PsiH0CZvV7xTzBm7oTEOgClGlkytDvURk8xgMNgr4D87g6bagFUPo76COpQcIeXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102505;
	bh=SIRkN1WuYjo1Nq/1rZpBelTJ/kOIpBVhXCUEwRPFSGM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Dznz/s/KNvndyqGqT4Px5oVS5xpDL7CHiZ0QWWwJ0jZPe0p/nAFqyFF80d/s59/Nr
	 0r2MYt/TRI0GSaFmP4uMweQLzf2iLd1pTSTCpwJTr3jQNX/vkPBnkixl6awzz34MPp
	 nO7UdOGMjpYyTFqMraiYGQ05+I3gm1AbiGJ1ro9S2hfuHkJE8n31OhyWZ0E2/CBW5v
	 IZAeheXa9sRzIdCPQ8Ha55EzLDIK1kGsAx7dn0ElhumMm60v63bVMXy3+K8dccW9T1
	 WMv0VkepMqskOpjaDdWxskW3M5mL+SBVy81rKHurweolJ7b0F24lyYpnxlcPeDvdxR
	 1hJohTJ1puQBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45B2540B2C;
	Thu, 24 Dec 2026 08:55:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E280A2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D41ED400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IelX5SzdJ_o4 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A144F4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kYuNtIIx
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A144F4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gebBxFvaz6VShgebDxmkAb; Thu, 24 Dec 2026 09:54:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102499; bh=e/Z1i/xDLkGldsLoKrfG9G2M0+/DE0Q3X5+IPJME5WU=;
 h=From:To:Subject:Date:MIME-Version;
 b=kYuNtIIxoxtJ9JREqhGFV4Wwq8XtnsRnCZOLaUdKkfN9q6tWSBK1aL+YrOEjgNP1j
 BpPXqma4+5eco1bsG0Ev2fx2OlunN8EqbLNq5AUyZ1TYNNUoD5OtWCPhLco0h/Art1
 K+eWpUs6zOyGck/h+5ielc5tu1EreCqYOIZJ5Yu+dbDagr9pRx4/pyAl3+0IFL+yhZ
 jjJY4sMv/gQ1HGg/fFbG9FBAu5Bw4fBS/ddlWtHV9Piw/bdrwcHsunJPYLyTxjr8ex
 0UvprMqjJqZaC2hHQL6R3r4UnFeECzqIBS3p/IRVc56/UYWrtuQtPtWYgmxG92PT7j
 TCFTMcyLCn4Vw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Christian Stewart <christian@aperture.us>
Date: Thu, 24 Dec 2026 09:54:54 +0100
Message-ID: <42bbf060452848cd044e62a74d3fe8115bb3a936.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCKI/z+dYW9k08gxVd7RkqZvsiJPP3XYx8C4Ltn5iD5U4sedsG5H75K2GLZJC/PeVIIR2xLHYUd/AtglezsuNZGh5kNDtEHTAyXZPy9W8lmZeOGRS3rZ
 0o4pg1O6uiPMa017DUMBTsIBZ5rEdT3DIRVg/XEzazv86WRzOjeTuEQn11XRv+H7ueDPWB9eE7o+KhhQd+6o30eyKNnfWiYDFyfghAJ+/LxkwwxAHUn9ZiLN
 oQcpijPzfMQeeyNw+iaAEg==
Subject: [Buildroot] [PATCH 10/10] package/crun: fix build with
 argp-standalone and NLS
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With NLS enabled on uClibc, libargp.a references libintl_dgettext. The
configure check for argp_parse links with -largp alone, so it fails and
reports that argp is missing.

Since configure clears LIBS before the check, supply the result of
AC_SEARCH_LIBS with the NLS libraries after -largp.

Fixes:
https://autobuild.buildroot.org/results/84327c956dc14dd9c194a4c75ef2d1940fd94be7

Fixes: 223596c75d73 ("package/crun: allow building with uClibc")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/crun/crun.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/crun/crun.mk b/package/crun/crun.mk
index abdd4a215a..c24a1a4e6c 100644
--- a/package/crun/crun.mk
+++ b/package/crun/crun.mk
@@ -21,6 +21,11 @@ endif
 
 ifeq ($(BR2_PACKAGE_ARGP_STANDALONE),y)
 CRUN_DEPENDENCIES += argp-standalone
+# configure clears LIBS before checking for argp_parse. With NLS enabled,
+# the static libargp also needs libintl.
+ifeq ($(BR2_SYSTEM_ENABLE_NLS),y)
+CRUN_CONF_ENV += ac_cv_search_argp_parse="-largp $(TARGET_NLS_LIBS)"
+endif
 endif
 
 ifeq ($(BR2_PACKAGE_LIBCAP),y)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
