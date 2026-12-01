Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5E9606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 09:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PDPyE+O/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68EC1608A9;
	Tue,  1 Dec 2026 09:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gy3LbMckN9-J; Tue,  1 Dec 2026 09:02:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B5F2607F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115721;
	b=qrcv0+LaYLqCkaH9+h43PMgSHIUUW8smb+RJzIp9bWWTzXGs86bSgx6WevXIuAc7LPgF
	 67ccwm9Rwa7oQXgxIMGUjmWuTFu2zEKpIKvTpgC7D8HW10+Fs8C/Kq4HaO/ewTd+8fgap
	 0oGUvUkjSRY8VRDMeaXjsPHOIjBIzcFNxjrKjkKoicoX039jKaP0pEdAFH04Xx7a+42jA
	 bsqDlK84RESDyfwB0ULvs2kvFEpFotnNyMEQL9gcg0aPVQD2xE0Xx1UaGVhSNa3bobpp8
	 RLryXYErcB/TseivHwZi6Y6npGtBOYDB0gVpYTTryANtkDVLnBuddKrRJumiN2/v8UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-Amp-Result:X-Amp-File-Uploaded:
	 Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:Received:Received:To:Cc:
	 Date:Message-ID:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=62XpLlER6p8/1Fi9g/i4veHci2O+lo9e8IE3QHaVU1E=;
	b=Ul3QXdjVwWG//cuCNTIyZs3usm94AFHP5/FI9M1yLj7rU5D9WAU7OH0lqA7tkbLWFnOP
	 6CCdG7Krd2aIE0RS6w6jCIlxzS7QPm04iDXVfGtVXo+V+eIQmWefoh1R17xjDRRawEqLp
	 ga1Bq8qwikmr1rf4ooBUjRh/DTgYB+3PCSlJcxop/3+rIq0tjIt0DGbda484qbO2N5Lif
	 xkyYDPpobQz9W68laO0JSDWgdLyrjMyZOz3DrSh3uEOw19fop3zDVzHK+ttNraE9nItDE
	 m5xWYQmYaZz+dwZvSvnEDBC1aK5qlbDFk38gSi4kcJYNiPo/6UiqwEu7TXxLgTqanfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796115721;
	bh=62XpLlER6p8/1Fi9g/i4veHci2O+lo9e8IE3QHaVU1E=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=PDPyE+O/GrKMDEp989YZCLppe/3jYv0/4ohBiy0hlmuBOWJPAYiHXJH5f4mC4+sFK
	 DZyEoe26ndEAsAr/Wo3Fkh0Zz5Iy0CMvEuRiq7sFYAg/UXBX3jQQnsp338SzTgOQad
	 zG5XKE3Pv5xTav7sB07oKKRfOCvXDotLqAvkBW9axIuPvVrFL+uCw7cMLRa3UnAPHA
	 D6KM4pSV7VCwoxChYjPQT5Chrac9vGHg6p0icslDTT9dVKK74r8fzMdDBactCtVW9Y
	 mxUNd9QjL4/1frWjXTfqzH6VWnmrgrrgAa/qouSNZFQwxNZu7hj65n7qjSRUZufNJs
	 mnyrdA+m8+WTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8B5F2607F6;
	Tue,  1 Dec 2026 09:02:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BAEE63C0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:01:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A12D4607F6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:01:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cSLoR-adAa15 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 09:01:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E08EF607D0
X-Greylist: delayed 68 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 01 Dec 2026 09:01:56 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=207.54.77.50;
 helo=esa3.hc555-34.eu.iphmx.com; envelope-from=lukasz.tekieli@mobileye.com;
 receiver=<UNKNOWN> 
Received: from esa3.hc555-34.eu.iphmx.com (esa3.hc555-34.eu.iphmx.com
 [207.54.77.50])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E08EF607D0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 09:01:54 +0000 (UTC)
X-CSE-ConnectionGUID: eEpFsU2sTyu9QIGcw4P8GQ==
X-CSE-MsgGUID: sJ/C32+NSz2C07IwHwhjxA==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces04_data.me-crop.lan) ([146.255.191.134])
 by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:00:54 +0200
X-CSE-ConnectionGUID: xPjsOufzQ9yQzzyJBZhQmw==
X-CSE-MsgGUID: Vvia1ifmRaKOHSXEdCPegA==
Received: from unknown (HELO epgd056.me-corp.lan) ([10.154.54.2])
 by ces04_data.me-crop.lan with SMTP; 01 Dec 2026 11:09:14 +0200
Received: by epgd056.me-corp.lan (sSMTP sendmail emulation);
 Tue, 01 Dec 2026 11:00:44 +0200
To: buildroot@buildroot.org
Cc: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
Date: Tue,  1 Dec 2026 11:00:28 +0200
Message-ID: <20261201090030.2284427-1-lukasz.tekieli@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] support/scripts/setlocalversion: avoid writes
 to the Git index
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Lukasz Tekieli via buildroot <buildroot@buildroot.org>
Reply-To: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Parallel out-of-tree builds use the same source repository. When both
run setlocalversion, git update-index can fail to acquire index.lock.

Use git status with --no-optional-locks to check for changes without
writing the index. Keep ignoring untracked files and paths starting
with scripts/package.

Fall back to git diff-index if the status command fails, as in the
Linux kernel's setlocalversion script. If only file timestamps have
changed, the fallback can incorrectly report a clean tree as dirty.

Reference: https://github.com/torvalds/linux/commit/ff64dd4857303dd5550faed9fd598ac90f0f2238
Signed-off-by: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
---
 support/scripts/setlocalversion | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/support/scripts/setlocalversion b/support/scripts/setlocalversion
index d492f2db2f..a29ecfb058 100755
--- a/support/scripts/setlocalversion
+++ b/support/scripts/setlocalversion
@@ -34,12 +34,14 @@ if head=`git rev-parse --verify --short HEAD 2>/dev/null`; then
 	        printf -- '-svn%s' "`git svn find-rev $head`"
 	fi
 
-	# Update index only on r/w media
-	[ -w . ] && git update-index --refresh --unmerged > /dev/null
-
-	# Check for uncommitted changes
-	if git diff-index --name-only HEAD | grep -v "^scripts/package" \
-	    | read dummy; then
+	# Refresh metadata without writing the shared source repository's index.
+	# Older Git versions lack --no-optional-locks; diff-index may report
+	# timestamp-only changes as dirty, but does not write the index.
+	if {
+		git --no-optional-locks status -uno --porcelain \
+		    -- . ':(exclude)scripts/package*' 2>/dev/null ||
+		git diff-index --name-only HEAD -- . ':(exclude)scripts/package*'
+	} | read dummy; then
 		printf '%s' -dirty
 	fi
 
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
