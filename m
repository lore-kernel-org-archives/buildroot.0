Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B99F606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H1oDqJdk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iEC1WPBl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BF9740AFD;
	Thu, 10 Dec 2026 15:37:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IHXqBrPAeWaS; Thu, 10 Dec 2026 15:37:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5037640B1B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796917028;
	b=LUKq0YBXnrHGtiEa002CNRJe0In2xuzC9ndMiopAOttqqepebpcWSbqC6r1NZycSk3t6
	 GCDbfYL6ZQRN/P9G+cleQMQmh0xAAZt7zvfQWC4ZW1EwQiGRptfdsffWyky9TjeIgP6Ep
	 ziJQeFZqB76BvbvtaoOMBiVDBl+YTq20rqzTSBWQYz0hDfy8FBTyNfiJaqcAYJHpOiHOa
	 Ohoc0iGPZt3svUqPodXUz7svS9/FsjG9jdE42UBsBTt7UZZOqYlVcf1E1Nyl+S6HiK2Gk
	 Tcs+wLqpC1hksOkWXpnoworR/+OJIfNqLXIWbs16U4//yv+yAJplkOoBZf5gphehyqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796917028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mpRwiT7mwkN8scsFS/nS4GLHAORIR1H9hpHLUm0e0lM=;
	b=pw+EnpiCprxfiJofXNAGctAExWx9+u83dhAShIrXrnnWh/bP6oZN6RXpCJqDvWr8N4Fg
	 8+ZTxMc9T4bYw0D0D68u1wcTlDMH1uMfeV+6jNh+x9IUMHDPP3AbkWreJ0arNF6k3MH0H
	 5njS26FG8Ew0qDETYSQELl8u+qM7pv+MxYKYOd3HNyOCylxZLEgnNFBhi0hzoX9/uzqF9
	 purZJxGn3ARv2pxelxZdhPN29A+A4ehRP78cp8/GORHAzdWT19hhgwVbKLFXM6aaZLPxo
	 O1rOU59OTm+NxV/gXiaRpGVfC4edAqG12YQbvX/cwmK/Gjg8Uzm4Xz/BpXTLUeWYbpg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iEC1WPBl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796917028;
	bh=mpRwiT7mwkN8scsFS/nS4GLHAORIR1H9hpHLUm0e0lM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H1oDqJdkensiHI3T6rE6haq0ymAleXO7/ljTk+ejU4Sw0R6uEgV47n34prUl3yzXO
	 a/jjCg+zpH2fL/pnGkuDxbqbYUPI1ToITOXaGRMaLatRC/tf9ObVT8om/Q8QjI3na0
	 TTvPIinnAr4U9LiwA2TlftaCNnsl0Af/iPq9oh1Eo51khG0/qoJvVtG52/A4qENvMl
	 ntQ/CxKCh5aPrxvMV4dOmli3MUfa6RhBipTeVaDupe98SZlKIBNIyYH6zsJVKpbleP
	 IhQ7yyI5mpxnjTn+zc49fqWZJykQR/z4La4QSVYcLBM5ffvU75RVScj0U8uuw3cZgi
	 8NS1jpj0/pEgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5037640B1B;
	Thu, 10 Dec 2026 15:37:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 98667372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:37:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8A2E340B1B
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:37:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VyTuf6GsDhYd for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:37:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 22EFA40AFD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=iEC1WPBl
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 22EFA40AFD
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:37:04 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bgCcxB1wcFYYXbgCcx4bS7; Thu, 10 Dec 2026 16:37:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796917022; bh=5s5184tT5Y7f9ZV1E4D1yVRY8D0MjgAdLqKtdoRxHd4=;
 h=From:To:Subject:Date:MIME-Version;
 b=iEC1WPBlDElim1zG/53mr/LjLg8cZU37Z3X6c/ohgDiXetvJuylFySDasEdyURaO4
 g6qSPQ2i1RlN2PDEM5hNKjPgnLWhEYjGfq8VJbhbUsPVE/dqi2zFUgh5qbL11o7P9Q
 UIIsit+TUnC1RjbvIzNyRj/saKk4kYPWD7g0gYmr6au7NIHZ3tt9OB2M1os8R/7RI8
 LnyHln658MAJpBKtiQ/cV6PaWEKNpU+goMETyI4mPgXx4SFzfvatTgmWYJxjFAUBZK
 Kceob2g38T4w3r0fnN1C373HPLQDGQmsubet3QZ5mE58ZduLvkQaY8wFvC+bSAcUM6
 pKc+n4dePRieA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 16:37:02 +0100
Message-ID: <20261210153702.93862-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210152959.3848422-1-giulio.benetti@benettiengineering.com>
References: <20261210152959.3848422-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPWtr530IV8xMrKr42NS/+h0ItRBGMndsiCZm7+G5BAE/iXmx7mSkxCqpvZ9ks5yL+vs/fYcWl1diXcd7T1w4WQAd8qw17JRUPp/Kn3YNY4+BIHKk80o
 kxDQQGOa3QxyEhvNz5piq5ZYV7esTKwZtvSM2JUyD2D4EFrrmWxjwndoK/WFkhsa5JQNUPEjYq0lnK1Z/OkJ+8B5vgbmEBBLGnM+SOyCDWJNkX9C+oqbffHF
 0Mjw/LIs54IQS3W8Hx5Ux2hG3aaTlc2X04TtZIbwwvmXF7DKoApWFwfS29ECh2vj
Subject: [Buildroot] [PATCH v2] package/resiprocate: fix configure crash
 with CMake 3.25.0/3.25.1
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

Since commit 79adde0180 ("package/resiprocate: bump version to 1.13.2"),
resiprocate is built with CMake and we preset
HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE=0, because the
check_c_source_runs() test for CLOCK_MONOTONIC can't be run when
cross-compiling.

With CMake 3.25.0 and 3.25.1 (3.25.1 is the version of Debian 12 and of
the Buildroot reference Docker image), configure then crashes:

  -- Performing Test HAVE_CLOCK_GETTIME_MONOTONIC
  Segmentation fault (core dumped)
  make: *** [package/pkg-generic.mk:263: [...]/build/resiprocate-1.14.0/.stamp_configured] Error 139

The root cause is CMake bug #24295 [1]. In 3.25, check_c_source_runs()
calls try_run() with the new keyword-dispatched signature
(SOURCE_FROM_VAR), which has no source file argument, but when
cross-compiling try_run() still dereferences that argument. The bogus
value is only read to write the help text of the try_run() cache
variables that must be set by hand, i.e. when one of them is missing.
check_c_source_runs() passes RUN_OUTPUT_VARIABLE, so besides
HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE CMake also expects
HAVE_CLOCK_GETTIME_MONOTONIC_EXITCODE__TRYRUN_OUTPUT, which we don't
set, and it crashes. CMake fixed it in 3.25.2 with commit 2f85ec0a37d1
("try_run: Avoid crash in keyword-dispatched signature when
cross-compiling") [2].

Preset the output variable too (the test program prints nothing), like
package/clamav and package/mariadb already do for their try_run()
checks: then no try_run() variable is missing and the crashing code
isn't reached. Requiring a newer host CMake instead would rebuild
host-cmake on many hosts that don't have the bug.

No autobuilder has reported this: their resiprocate failures since
79adde0180 are only the missing .git directory and missing sox ones,
so presumably none of them runs CMake 3.25.0 or 3.25.1. It shows up
when building in utils/docker-run, and on Debian 12 hosts.

Fixes: 79adde0180 ("package/resiprocate: bump version to 1.13.2")

[1] https://gitlab.kitware.com/cmake/cmake/-/issues/24295
[2] https://gitlab.kitware.com/cmake/cmake/-/commit/2f85ec0a37d1ad75956dd81016a8c7ab90ff845b

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- explain the root cause (CMake bug #24295, fixed in 3.25.2) and why
  presetting __TRYRUN_OUTPUT avoids it
- add Fixes: tag pointing to the commit that introduced the issue
  (there is no autobuilder failure to point to, see commit log)
- subject: the crash only happens with CMake 3.25.0 and 3.25.1

Build-tested inside utils/docker-run (Buildroot reference image,
Debian 12, CMake 3.25.1):
- at 79adde0180 (resiprocate 1.13.2): configure crashes without this
  patch, passes with it.
- on current master, together with "package/resiprocate: fix build
  without sox on the host" [3], which is needed as well on hosts
  without sox (the reference image has none): x86_64 bootlin glibc
  stable builds; utils/test-pkg: configure passes on all toolchains,
  build OK on bootlin-armv5-uclibc and bootlin-armv7-glibc,
  armv7m-uclibc skipped. bootlin-x86-64-musl, br-arm-full-static and
  bootlin-aarch64-glibc-old fail later, at compile time in rutil/
  (strerror_r() return type with musl, missing dlfcn.h when static,
  std::hash specialization with gcc 6), unrelated to this patch.

[3] https://patchwork.buildroot.org/project/buildroot/patch/20261106163259.832314-1-thomas.perale@mind.be/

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
