Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0921D606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PIgd4fmE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hcT2VsGn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAB6B40CEE;
	Thu, 24 Dec 2026 06:56:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id re2tImh5gzTy; Thu, 24 Dec 2026 06:56:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0C01540CD5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095397;
	b=cpTE7L6YcUTOmx8X8bN2pyRfA5YFQbcKWW0Fa2sgyc+Q2WQYZN1zKoKvx0ATpMTjvFbI
	 AdM9gLgb4UszbAWhtr3FHtAcrqsgSk06cnz3hvlT/N7jD42GyAC0v85DwsBHaQFs/PpA1
	 6sgS3e96IDuld62fTeZW8+S3VDsY/vQuwQsi7/G3kjywFuzUQSCANrOT8ft0geqEx/Biz
	 Sg6klmfSgq//qi1xhIhP8sykhennzFhvIvR9kyABKC1FaZlOB12GjYeEYA8Id3Uycucds
	 skxL0wgdlbAPKfDiRSh7D0vs1jpquX0KsPa1urnGJygOQGx2NQziALkBxINLwaVmt/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uiHdmkacTJ1mjYTuLVAjo16aq//OyTKpjRr1xhiwQPI=;
	b=pHQjZTD1SFyVcoxZFtTknaogPsl9Q8WVv18OCRQEHOuFKb0SBZmO640PrNgLIPrOhgBe
	 KwPF1wrLXxvShEGnGwJAIiR7KZuJIDuW0Qh1tCuEqO/y0BfWNldQ9ptTHyVcXPzCTUMj2
	 DsOOIDpvZEO9xzgVn+sxes6i8dgL5au9xTJTe+Lgkn1JdRq3CO9bWu7an/RxaO4Bl7GaE
	 Lrw2mUmovYwtLPnVsXsJURGZvnXmfCG8XNQr+4SPrQelxSvBgzuPY77D9nCUyCik1Dagr
	 jlGImjepu3VhmlVhC+0EyAwTw1asgCtAQpJ3uQk3kCE3QPuiyXd8YbF/ljGp1jJrfyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hcT2VsGn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095397;
	bh=uiHdmkacTJ1mjYTuLVAjo16aq//OyTKpjRr1xhiwQPI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PIgd4fmEVEaLhB1ir4t11bbtjgiL4Jr4q0CVH1heFnNAMx+z5dJUG98psYL10V1+l
	 5tTsHCVAmWmM8aq5/zeByuWf6UgbcNH7J12HGT971+DiAObQLEoR3XIDggmBsXy0iv
	 EeQQAHb8L7ZUz9mXscYHxtbDz/EAKYF78aA446tuUABbBPpj2+YgAhuPmy9sG7Wrgw
	 ndVTV5UNK1bpmcjcQFRE6sa7NZ+lfSVG3UGTgrASuDS+DoCSVgRPSinh9/+ll8+PFt
	 JG9M8c/widYIo+h8pH46Ks6FBENXMmB6Nf1ozK6Z/0XYHIEvPO72akogQgsVQX10MM
	 +ZMJBq6bINGvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C01540CD5;
	Thu, 24 Dec 2026 06:56:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2933F2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2704040CCA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E0DevGoTmgS5 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 11EF740CC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hcT2VsGn
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 11EF740CC9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckVxINK7iOfWgckXx6LPv; Thu, 24 Dec 2026 07:56:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095389; bh=z6rDfF98Q9WBbpp6++knjgJW6GU95/M4Jyslu0gBVG0=;
 h=From:To:Subject:Date:MIME-Version;
 b=hcT2VsGnrgs59i5uWS9fYDPnO9QEFLQ4Yu22lcTkLyDZYlfFfAQDOrQ0lrorMEST8
 OazIMwX1AV/kx2SuIjwbQaL11AWmR3meo5RUAEvnbj5TzgtgaILtpBSb9M34c1XijT
 YE/26W8PZkNjQvbGuzOjvizDgUZmd5NWsMedIGJwkWA5HcvyvhBRbGUUT+71JwO2BI
 WsvOpnCycUUYE898+2LpDvIlRW5aTaF2ibMtlxJ3L4BrfAM4zf5a0Aeofvg4ZhV6uk
 aoyMu5OpNecmN7I8OVVlmjK/JBIj+ZVMFu+hu+ogpSk8K0yJh3Xlu3vqsfSzoRrbTP
 Gr/qdYZzfeTkg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:56:22 +0100
Message-ID: <0a0d2a1e78a1bbef0583ab389b2c689658adb374.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKoyGFl1K3Xadv5SIr2gLk4MpX4WBj7byMJwUy5KFrvWgKUOuevglcni7xyPN0IwH6692+Iadmoyo8hxFEk0yogY8dwOHaGH6KPONxTyqT/a3Fi9vPn1
 GKw/PnWoTKMINRMijhPNKuNEZjisn97nlwwJhF5xvofzae6PpUKKYQWAxmXH3FfFaNiWMOoqsyz6Z3rG2UKb+DnL5OxB3ng3qULSUMTXxOzg9RfF7kqRKijM
 j4vl6X5uFE8h9xYVN3O3Q3r92WCTHhydyeQOxG2oUizxswkpd5IMEXYqWVsTDx+Ns89gDCJCgy1mXY75sQ6rBA==
Subject: [Buildroot] [PATCH 03/21] package/weston: only use the GL renderer
 with gbm >= 21.1.1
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

The GL renderer of the DRM backend needs gbm >= 21.1.1, otherwise the
configuration fails:

libweston/backend-drm/meson.build:56:2: ERROR: Problem encountered:
drm-backend with GL renderer requires gbm which was not found. Or, you
can use '-Drenderer-gl=false'.

This happens with the gbm implementations that provide an older API,
like ti-sgx-um (gbm 13.0), or no gbm.pc, like sunxi-mali-utgard. So
only enable it when the gbm implementation has the FD_FOR_PLANE
feature, and use the pixman renderer otherwise.

Fixes: 4ee858808d13 ("package/weston: bump to 13.0.0")
Fixes: 6fc32c5697c5 ("package/sunxi-mali-utgard: support the wayland driver")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/weston/weston.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/weston/weston.mk b/package/weston/weston.mk
index 522365e06e..f81b731073 100644
--- a/package/weston/weston.mk
+++ b/package/weston/weston.mk
@@ -50,7 +50,8 @@ else
 WESTON_CONF_OPTS += -Dimage-webp=false
 endif
 
-ifeq ($(BR2_PACKAGE_HAS_LIBEGL)$(BR2_PACKAGE_HAS_LIBGBM)$(BR2_PACKAGE_HAS_LIBGLES),yyy)
+# The GL renderer needs gbm >= 21.1.1
+ifeq ($(BR2_PACKAGE_HAS_LIBEGL)$(BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE)$(BR2_PACKAGE_HAS_LIBGLES),yyy)
 WESTON_CONF_OPTS += -Drenderer-gl=true
 WESTON_DEPENDENCIES += libegl libgbm libgles
 ifeq ($(BR2_PACKAGE_WESTON_SIMPLE_CLIENTS),y)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
