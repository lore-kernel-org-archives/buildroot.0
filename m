Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291B5606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 12:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PDqtRxev
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE0F981E48;
	Sat,  5 Dec 2026 12:51:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CTiCYfMamJWn; Sat,  5 Dec 2026 12:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FCD68149B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796475062;
	b=F6ODCKwqYPF/dHyrwYdO9N6t1VEFfn76AM91DKNrvqIBUIlGjCqtjFMUU7dPYgW7Wake
	 RWTuxEwlk9z5aajp94H272mUFU/ZaKCjCqxyao4J/tYO6HcYZ5VGOoQXHAPENatlLyAXv
	 BuoLEWWbOPUkkJbVxHDjLv2HYT2TDWq/csush0h8jrxm0obx3OXv3FUTuECq0f/xyupZ3
	 oSRr4I5FuaL6QlXOFu+bHhYVvX7ptnaIiQHbbQItMHlkSx8Y5LZMQwoISm0AHGYVJsKxv
	 Zvh5cNWizRm9BNEQxgIeOxtlnlkhveLOrvYyjUlGDxa6AxB/vRVuVN8DNIStu/T4aQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796475062;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:MIME-Version:Content-Disposition:X-Operating-System:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LVIdu5DJJ6qjF9cg4ImPzO+3r13sj+enTL9JdcKp5iQ=;
	b=UYFi904JZTwVuFlNlXdeuS+nbwyksbDaERlKKrfZBwpKzsp06QviHyaWgT3vj9iQpdXB
	 rZrPGQyDl+2ZN68DiRgzoLwM1IdqONYtw5+0As8/4DJawcH3JOkLrFHXv34yChBNulifB
	 LEMCbyr9G7JIOGnK7rB/aTR8IfgkV/zOMB2g24exeaHsv74jZBo4Hsdph7lDRlZYd5ybL
	 GigiiDLoFh98w61vVCxZc8aQsF9NjAeCRZykyQhBFHUcQMb1GgUBnDyC3jeO78X3e8ILp
	 mtkmaNpHYTNnFccybIRgBBZwGa+XhriYmT1iRp/5Em0L8x7Wed2DRPssVAsZXpOldvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796475062;
	bh=LVIdu5DJJ6qjF9cg4ImPzO+3r13sj+enTL9JdcKp5iQ=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=PDqtRxevYrxN7V/VpXWXd4t7Qnkh+971QIvh0Hw4jqafqSO5NnQ78B3oxD5WG9gkf
	 hU1Yy1jZaW/GEO5YleL91rP44OcbuZfLFqAYKzdRwhBp/zm2weNgYyP+bn7lW4fNQ8
	 wzyEkC25fJxzhG33TyqMryh7rY3lvHj1babpZzvjPoBDnqI851SMvpOu1lVLnEJ3+g
	 BZXd4odff92Ap1IaP5/Gh6+fH4und7EvgwCyQakUtUxUqEwsXOLgv1Xnl/oAO09iBa
	 yFdCZVQucDDNQdqIE/+Rlyf8aU9Y4EPoGoUUsVVQopw0Vlxa1WBiMauYnXeAdccSRt
	 Qmuz7IPFJW5UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FCD68149B;
	Sat,  5 Dec 2026 12:51:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B92E22BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:51:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E6338149B
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:51:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wgwHaNHSrGMJ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 12:51:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A414381329
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A414381329
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:50:59 +0000 (UTC)
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 2CF3631E0DC9; Sat, 05 Dec 2026 13:50:57 +0100 (CET)
Date: Sat, 5 Dec 2026 13:50:56 +0100
To: buildroot@buildroot.org
Message-ID: <axQIsNujhDgiClBm@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Operating-System: Linux 6.12.113+deb13-amd64 x86_64
Subject: [Buildroot] [PATCH] package/uclibc-ng-test: bump to latest git
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update to latest to fix some issues with musl/glibc builds.

Fixes:
 - https://autobuild.buildroot.net/results/a4f/a4f42f5b413a042bdb0fe36e3dbe328c8bd53f14

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---
 package/uclibc-ng-test/uclibc-ng-test.hash | 2 +-
 package/uclibc-ng-test/uclibc-ng-test.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/uclibc-ng-test/uclibc-ng-test.hash b/package/uclibc-ng-test/uclibc-ng-test.hash
index 38621062be..fa4b7a3885 100644
--- a/package/uclibc-ng-test/uclibc-ng-test.hash
+++ b/package/uclibc-ng-test/uclibc-ng-test.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  fae9be86b0eb050e139047d934e7e02599d074d481523dead65ce164c8453500  uclibc-ng-test-132c6134d69146bcafbdda68ae3a9cbd9f8fb921-git4.tar.gz
+sha256  eba8a81c4303b5961e0be9a538fe3b2bad1483fc70b3ccd07423242f8ddf87d4  uclibc-ng-test-9f3ae35faad86b0dffadc59d84cacc2a2eefe2bc-git4.tar.gz
 sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  COPYING.LIB
diff --git a/package/uclibc-ng-test/uclibc-ng-test.mk b/package/uclibc-ng-test/uclibc-ng-test.mk
index a80b64349b..0c8c01ec13 100644
--- a/package/uclibc-ng-test/uclibc-ng-test.mk
+++ b/package/uclibc-ng-test/uclibc-ng-test.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UCLIBC_NG_TEST_VERSION = 132c6134d69146bcafbdda68ae3a9cbd9f8fb921
+UCLIBC_NG_TEST_VERSION = 9f3ae35faad86b0dffadc59d84cacc2a2eefe2bc
 UCLIBC_NG_TEST_SITE = https://git.uclibc-ng.org/git/uclibc-ng-test.git
 UCLIBC_NG_TEST_SITE_METHOD = git
 UCLIBC_NG_TEST_LICENSE = LGPL-2.1+
-- 
2.47.3
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
