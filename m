Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA5B606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mgsog+37;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FCsWK/yf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7912240B1B;
	Thu, 10 Dec 2026 15:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pIDGpX0hgQ8k; Thu, 10 Dec 2026 15:30:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4791840B9F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916607;
	b=GkmtBvNZEn1hdglo5XZ6BIEs4OVFuME10aRYXQhCtO8wzL9ix+WKxuRVRc0DROXfrn7o
	 GF9+SvSG0owX6nKiZAPfogzVrybTQQ9ljVBJ2gsyNMRozsqhe4PaXCIZrtcP5QsG/tMN2
	 6P6UzjmRh10YCQdBy23fWZZFC8mfzps/DkXknIDWHRuewaRsnLiN0/d8nAhQPELg2FSSh
	 32YRwVdu4JYCdTUGf3KH/VsaL5/Os6vFhEZg44ZuL8xUDlWzwfvfn1aDv5BRERDvBMTof
	 2CgJjD7HrzC4uqVYr0L5/2zHuGqxkTjIWkihoMQWY16oEFbbo/vcqMNAhHcMEDalepA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6N1cOb7GOUFeKBkBtHLdSrLLv/zkE1U9qjIwiNXjZ4U=;
	b=QbVR1kmMlOly5oZVpAJi19f1D+O2GjG+wphwi+g88Tvf5ic/cl7NG3E4R13EKym+v2XJ
	 Rn+vqKpjM0GcWCSdEbi0HaLxLF2f9spQglzn2SFwrOYDMpktSuZ7gvdzxhDbpIeyAFL3u
	 6m83Wk5pcpmHIOOTRNA1/qdLDmc9GHZO/Bg8/6Bi66R7H2XXxNyfWDFaONnqCPVjwYwsG
	 7ng0g5qTtxGeDjqXugitE7nHIRLt+MIgagrviyi6OlbcFgfppjJySSQ+R4HESTxFTEvXJ
	 bFaHiS8/MSsBxbQna7plR7lvs1CXh1q5WBwpYAlNaXhvfGvul5qo5nl55DTZTtjN4oA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796916607;
	bh=6N1cOb7GOUFeKBkBtHLdSrLLv/zkE1U9qjIwiNXjZ4U=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mgsog+37owKpUkrkBS0SCgKU4v8gDKwDKT/N/3cqatXcrtBg9edoj3QM0dKB91x3v
	 EGfEM8DUqueYPe4HWTDteKh5F6YsiOCn6c3T/5e+z/83jncj93BHs/JWjhdCiGdOCh
	 iUmrGR1kYRKesvZXcGUpkJRqb4MEzjTyBs1aI309YxmiSSVTXToUyYGEQUiAwkVbk9
	 kKqmPz0hHm2h0m82Wp5qF/aB3lq02+bSPAf0KBm6o/Yxn1iiTLoa9zD+N+xrSXCdsb
	 t/9Vjb9WkcsTn8rb0yrzwtKY+n0IeRXY6v4FbykGM+WgxQ3xLgZ+cFI3jYjUqexbH+
	 Wq65AnWZQCe4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4791840B9F;
	Thu, 10 Dec 2026 15:30:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B1AF478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:30:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3CD588200D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f9V6k-Cz2f1W for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:30:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3CF28200B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=FCsWK/yf
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C3CF28200B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:30:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bg5nxAxE9FYYXbg5nx4Xyt; Thu, 10 Dec 2026 16:29:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796916599; bh=Gz87gWpl70tI9/msQ+gMWJCksFrYKRZp9d2uDAG0pN4=;
 h=From:To:Subject:Date:MIME-Version;
 b=FCsWK/yf4OR88Xmbb+0Dov0HW1IQUElu8C0yGOXRAzkD1JHEENEYlmhX6hJsTlkQw
 rMi0qsn45c1qVmBgC9RR5mH1rXjtsZKYE+LdQ1hCluV/p20NMRa3FRGa6E0FjHBJmx
 /ZVP7mRCEgHI3DETOeE6OSxk68p9lhf3KfyWHs5DHfEsX4xdnu8s4btN8QzPZx0Uce
 xk7GhQvjlBLvpoPJbIOOGs58ASmd8s9oWZ352X9MJ03qb8Xa3X1XMg0LbpS25vgmyM
 j1SqqO5s9zf9CcEySlexz/EJq09FeLKLXw17rXfHYU9hEwLrEGBUJ46Nlj5DZiOHlP
 Jey6dSkYIuuWQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 16:29:59 +0100
Message-ID: <20261210152959.3848422-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ6ecCH5Ep94amzX8oWcNO3Gs/Oa2ZHONLCYoxeCPKt90vJaCePuni5Jdf92I+wK0zuWjdhuhHM4iBayJHBx5QpqhibMR/L66JVhMxXHgk+0+9om9x2G
 CypvaKICH0XcZBIP75VDTkm/ulBBJv7OO292oYwgo77hHepR7st6yvv0e0q3EU/rqfn8vYmz2DOAeKXmeBuMY4BmbYJ7GiB9ggMFS63o5HF/N5CWr1DEtzMM
 04toVc83gYRPO3+oik3ED1bWcj0gHK/1cJ1DDwlPEMTPyS8kylh9xIm4eMv8LatW
Subject: [Buildroot] [PATCH] package/resiprocate: fix configure crash with
 CMake 3.25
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

Commit 79adde0180 ("package/resiprocate: bump version to 1.13.2")
added -DHAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE=0, because the
check_c_source_runs() test for CLOCK_MONOTONIC can't be run when
cross-compiling.

check_c_source_runs() calls try_run() with RUN_OUTPUT_VARIABLE, so when
cross-compiling CMake also expects the output of the test program in
HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE__TRYRUN_OUTPUT. With only the exit
code preset, CMake 3.25.1 (as shipped by Debian 12, and used in the
Buildroot reference Docker image) crashes while configuring:

  -- Performing Test HAVE_CLOCK_GETTIME_MONOTONIC
  Segmentation fault (core dumped)
  make: *** [package/pkg-generic.mk:263: [...]/build/resiprocate-1.14.0/.stamp_configured] Error 139

CMake 3.31.6 doesn't crash. Preset the output variable too, like
package/clamav and package/mariadb already do for their try_run()
checks.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Build-tested inside utils/docker-run (Buildroot reference image,
Debian 12, CMake 3.25.1), on top of current master plus "package/
resiprocate: fix build without sox on the host" [1], which is needed
as well on hosts without sox (the reference image has none):

- x86_64 bootlin glibc stable: configure no longer crashes, build OK.
- utils/test-pkg (default toolchains): configure passes on all of
  them; build OK on bootlin-armv5-uclibc and bootlin-armv7-glibc,
  armv7m-uclibc skipped. bootlin-x86-64-musl, br-arm-full-static and
  bootlin-aarch64-glibc-old fail later, at compile time in rutil/
  (strerror_r() return type with musl, missing dlfcn.h when static,
  std::hash specialization with gcc 6), which this patch doesn't touch.
  Without this patch, those can't be reached with CMake 3.25.

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261106163259.832314-1-thomas.perale@mind.be/

 package/resiprocate/resiprocate.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/resiprocate/resiprocate.mk b/package/resiprocate/resiprocate.mk
index 4af7bb7e76..2f08366508 100644
--- a/package/resiprocate/resiprocate.mk
+++ b/package/resiprocate/resiprocate.mk
@@ -21,7 +21,8 @@ RESIPROCATE_CONF_OPTS += \
 	-DBUILD_REPRO=OFF \
 	-DBUILD_RETURN=OFF \
 	-DBUILD_TFM=OFF \
-	-DHAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE=0
+	-DHAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE=0 \
+	-DHAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE__TRYRUN_OUTPUT=
 
 ifeq ($(BR2_PACKAGE_GEOIP),y)
 RESIPROCATE_CONF_OPTS += -DUSE_MAXMIND_GEOIP=ON
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
