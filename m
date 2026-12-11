Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F3E606A329
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZkgTZo7s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9857660A87;
	Fri, 11 Dec 2026 13:01:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jfU7BKvL_kmT; Fri, 11 Dec 2026 13:01:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE74C60A9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994066;
	b=EWbze47T2zRpr6G55O/+OHNg61XXijv4KgDr3GVhXC970IiOu7BfFQhQ5h8EmGlm+3/s
	 Zil3jt1XxZCUHO5wUD4uiZusLeah/SMuobDy93BDqeEhmJX1Or7C7ZbpWVdN7jzyZ1SH6
	 WaHrVzafHV0xHjirCfl2q7+wMiHTR3+0NYFcGIpEgles5e6iccZSLaPa0mibT6gkgRMhs
	 ba7IKTPDR0VCecTHfDMGLeelwx+nU4GrxPEaZXp/geubbtob2Stov4Am10euiOmNmdywb
	 2aizidwo2OnV9Iz0BidyY+Lkn52vtDNkKxtywE5y7JEp9vG0SZ+op/cCMwAQyOJcAfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Be7vGij0qC5aBm5jJVXQjShBVHfB3fbVuRTT6IlpQIY=;
	b=hu/EYc+PPSKshJ3Lz2Xy2MzLOkZ2aQ4cxBEDJIOpSXpSxeoC9aNM4roGifpour5cvWDf
	 0B4I8zDnC2SEUkqHBigC5URCjlm2JYWeSC0ftJPiTMo9A6ijgFmaM01SVIEqUquUCUhYV
	 R1Lf2aDSYnfsjD3f8U03BbO1XqzIn3Z5BlnNZT4yCpEohSCiGuNFOsCwi5WQhGX24YGcZ
	 VWEELv555qMDhvxcyPumpW4asQp2e5be5rwCCK3zqpSm8JPD7RAmpWUwkh/kiC4l3PuqG
	 wq0yzMCkAZ9DbiM8dsplGBpXIg9o8aZtL5JOYwp2HeSwOqk7ThwTXobozhfhVHgFm7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796994066;
	bh=Be7vGij0qC5aBm5jJVXQjShBVHfB3fbVuRTT6IlpQIY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=ZkgTZo7sMLinm82rABP8weuF9lj5AKG9G1uLMZa1BBL+wYVnuo5kpxH/vDNG33JTy
	 cl+ydHTxA+Jcs6HB5u9Mm6GzWSsneH42YSeoHxBG8HCWg0gT/HvTyhJlrXeG3JwchS
	 HqsHFKoY9DLAF8wmbQC+H4nRN7LO/ougDUqaCbp1uqHEbqniJNsZWhSgVrZQQKmyC7
	 wUtb9mY60cU8PrqdpDtkQtb0BDSBsgYUOg7kUCacr5rf6E0tPPN+upez49tsY2o7X+
	 SNsZeX0ZYTrjV5UJmTRLHUYCFswSkdGZ7khbtefInW7sf4fERPvFvUZ2sZBnf9rUuk
	 PHoN2N0wpB6/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE74C60A9F;
	Fri, 11 Dec 2026 13:01:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D47D762
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9A4A640AE3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BIJSwfkoey95 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:01:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C92640ADB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6C92640ADB
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:03 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5588e01920so98605366b.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796994062; x=1797598862;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sAzd88RUpeKA/DYXs7OIaiqq+0ynwIRVxjiIhNRXgCM=;
 b=TaBJp/7ZbHrW7PuFFFqr1QOTjbsNwSJdkjA0I9oQzk9MXCuFz77JZRhaql7zGaF5gq
 iWQPVNwJxw5ik0rDqXDP3d2CXXOZOXvZeHDctVAg05uj8F2CKn/szWMiDJ1ezG29Uexy
 wKu6GUXymmbCCfxKmFKkdK/QXje8ux0T2XrPkK5Ck1QGiB7H4gt36HEo3R6CS8XIcQPR
 O0Nbdx1Xw1SVvk9VU6njo+QxK/gt4d/2a+/ANWRQHf8nTb6Jidp/9Wt/b7pmN8VpshbW
 /uGdoKTGY2nDynK8ufqgGO1LLZzPZPP8FFJM8Fmzc8EOZWQWXuJrT3W4fRVMqSxOnjlE
 dI1Q==
X-Gm-Message-State: APuU4Z9vDo9Xv3lM/KO/dJRBGAVApB9IY/KdmxlWFWk/Djc/nZV+RuLv
 nHW2vpx/HoM1e+u8BsYdUl9s2kY5QP5GhjuzMNEsYmxJn02WnBBzM3L4LBztJA==
X-Gm-Gg: AZFdTZfkTmgisQQyEA3m17+XTXrMx6ZjjOYB+etRwwcepM9S50JD0xouHNx31Gg0SFs
 XB0Dv4BqVabTSrPTKCWwryWFbNnh1EPWGHLDrNTBignMrEM3Tpbs66IJ1CovtNOF+AkThi/wi4w
 xQzsS9BieAYwwRnLlWnhgES3j8ag2kFhQVN5onlUFKN3JK8/xcUWIdUwOden413RjE5ndeM1Asd
 4bdE4dWEpQQ5p7j2X6CzJ1Rp0hkeE6q9o2yOimjwKwO4btMqUso+gGYWQ4sEq7Qn3hzIMej09Yq
 e8ZAvmRrq5VyYZ2348FC44No33y50CbWDUxeAJ4OryZPa+R1V8FolwZvideyOAC3yt/4ilTDeKp
 oCpkpGEQpKs3HSrqsGkjHKuppvpamx46A55E7bRBwwOjbxgCtDMyyhgPir6d2Dd1H9humcBHAQ9
 T70nM+nO6gzGzY+sVen4kTxp0EfCNVPbUJQrX0PoeFycMavZrwb+ol1qnPlFy0Ss0Az/1Ey1M+3
 U8OgOnqOmi3saWtxztSBXLNLaGYjRg3oV/JCiIy0aW9ryfC4q5zSKknOuCVdoNhtt8KGgqU+zgo
 KKCMTDVd6aHDxg+MbiGn/Vl/VSEorpeXeJqSe30GEhEC7At8QFU0y4hyC44nVkZD67/axoi/i3w
 oB7WVdD+cbsXzb1Ci6/xCMc2ep68PEQ==
X-Received: by 2002:a17:907:7296:b0:c55:7294:38b3 with SMTP id
 a640c23a62f3a-c55d7b24226mr121670566b.4.1796994061606; 
 Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0972f91sm77315566b.32.2026.12.11.05.01.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:01:01 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:01:00 +0100
Message-Id: <20261211130100.1049658-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5] package/which: fix getopt prototype for GCC
 15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

which ships its own getopt.h, which only declares a full getopt()
prototype for the GNU C library (__GNU_LIBRARY__, defined by glibc and
uClibc-ng). With other C libraries, i.e. musl, it falls back to the
K&R-style declaration:

  extern int getopt();

GCC 15 defaults to C23, where empty parentheses mean (void), so this
now conflicts with the prototype from unistd.h:

getopt.h:105:12: error: conflicting types for 'getopt'; have 'int(void)'
  105 | extern int getopt();
      |            ^~~~~~
unistd.h:127:5: note: previous declaration of 'getopt' with type 'int(int,  char * const*, const char *)'

Add a patch, submitted upstream, that uses the full prototype in the
non-GNU branch as well. which 2.26, the latest release, still has the
old declaration.

This issue has been present since commit a75b8623f551 ("package/gcc:
switch to GCC 15.x as the default"), as GCC 15 is the first version to
default to C23. It therefore affects 2026.08 and later. Configurations
using GCC 15 with musl in earlier releases are affected as well.

Fixes:
https://autobuild.buildroot.org/results/ce5f6d2371132f7044abb37bc86794afcf07c167

Fixes: a75b8623f5515d99bec48f96586115953150558e ("package/gcc: switch to GCC 15.x as the default")
Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v4 -> v5 (Yegor Yefremov):
- the autobuilders now hit it (GCC 15 + musl), reproduced on
  bootlin-x86-64-musl with utils/test-pkg (Thomas Petazzoni)
- use the patch as submitted upstream to which-bugs@gnu.org, with an
  Upstream: tag (Thomas Petazzoni)
- explain the root cause (__GNU_LIBRARY__ fallback, C23 default in
  GCC 15) and add the Fixes: trailer

 ...0001-fix-getopt-prototype-for-GCC-15.patch | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 package/which/0001-fix-getopt-prototype-for-GCC-15.patch

diff --git a/package/which/0001-fix-getopt-prototype-for-GCC-15.patch b/package/which/0001-fix-getopt-prototype-for-GCC-15.patch
new file mode 100644
index 0000000000..ebc7827128
--- /dev/null
+++ b/package/which/0001-fix-getopt-prototype-for-GCC-15.patch
@@ -0,0 +1,43 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Sun, 31 May 2026 22:39:06 +0530
+Subject: [PATCH] fix getopt prototype for GCC 15
+
+When building with GCC 15 and musl, the fallback declaration:
+
+    extern int getopt();
+
+conflicts with the getopt() prototype provided by system headers.
+GCC 15 defaults to C23, which removes support for K&R-style
+unprototyped function declarations, resulting in a build failure such
+as:
+
+    getopt.h:105:12: error: conflicting types for 'getopt'
+    unistd.h:127:5: note: previous declaration of 'getopt'
+
+Fix by providing the full prototype in the non-GNU fallback branch,
+matching the declaration provided by libc headers.
+
+Upstream: https://lists.gnu.org/archive/html/which-bugs/2026-05/msg00003.html
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ getopt.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/getopt.h b/getopt.h
+index f080053..081334f 100644
+--- a/getopt.h
++++ b/getopt.h
+@@ -102,7 +102,7 @@ struct option {
+    errors, only prototype getopt for the GNU C library.  */
+ extern int getopt(int argc, char *const *argv, const char *shortopts);
+ #else  /* not __GNU_LIBRARY__ */
+-extern int getopt();
++extern int getopt(int argc, char *const *argv, const char *shortopts);
+ #endif /* __GNU_LIBRARY__ */
+ extern int getopt_long(int argc, char *const *argv, const char *shortopts, const struct option *longopts, int *longind);
+ extern int getopt_long_only(int argc, char *const *argv, const char *shortopts, const struct option *longopts,
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
