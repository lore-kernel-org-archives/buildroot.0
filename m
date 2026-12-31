Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7E0606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K6F7q4OX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jIGqsto9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 090DE40643;
	Thu, 31 Dec 2026 15:16:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cJx1kOpRPHFC; Thu, 31 Dec 2026 15:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5E495405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730194;
	b=fvHEFqBE0rmqGePGSXs2EvpnZRcLgSqeazq3fgtFweaMkSr2jOyEdZdxGNA9LATP9R2s
	 t174Nc8Kcbv+wBHX+fJKwcf/er5FUIBFO9jB158RV47HzGncteWoSzZtCnvnN0NQJ08pm
	 CjBBC9Bok7JchJyMKWTYCVJqvYK12xCsUzT4J+I56ukfJoyXA5foTKfHA/I3d4eYM7Adu
	 2lWTmA0kzg6zK42kO+L7O2Vgan9W58dF7ONYyI+l+7ki/WKJ9XJgWRUxLIgvp8UFTaRdg
	 JAGV2AoA0ffs235HMP4C3w0WABGHq3XvB0hbbtk8dnuH63Svkc81+BQ/6djPfHwMq9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mb4qPzES+5/I6cTqeEp6kJOVxvRh10r0butpHlgyhKk=;
	b=gJrTmPGO7FokSmif2o0gkazEHovtZh4y4yOnoWz0+ertR8z1jNSHz2UcHYyRMdJxuW8u
	 Iuk7I5eMTUeMGgw+JhsN3ih6LkU+87S+c1X5zwQNNU8oo0KvE0w4qqbE+Oa2Sc7ij8XmD
	 A28B6bziN+9YImTBzK2lWGVzLBpwF8Ui+ajSB3NSQ7NQ/Omre2JGcydxiO6vlV8RSKF43
	 m8bAf+Ib5xZDhLzEOFWen+GoXJkVXRrYxCezpudvki9H4IMEjbhTvY/oyNvywKvBSZiFz
	 0brWiqiS/g9fdJf7r8hakBDILjQjHbRas0tlvj7h8q7bJ8Ni0r9KraekuZVAFXZ8y8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730194;
	bh=Mb4qPzES+5/I6cTqeEp6kJOVxvRh10r0butpHlgyhKk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K6F7q4OXVxxvKRdLCTq0XtnEKzgTbIk2l4xWV8+zRPxdS4lpbKPU8xyuuyWRCdSM4
	 3vnrSH8yPhyDhemhX5EWJMHtiaDAr6TRcsZp7NWqIDLdexKYzuDZLZddk5lqTcAxpc
	 JD43PLMSWgE4uAe60ne79uk7gPF2c/i3y3kI+fQVRZKvR2MaX2XwzG8udgLKDyxTwW
	 mVmhB47FgV+mDA7nndRszCKfMoYE3WH3uKX+QxD99F8OPP92MBq0dWoi88PbJDb0OA
	 r6FRBJtlwQV2RnsQ8imHNo6HeIC+X0lbYuDaUDvUoWeo/JyaFakSDFeldQtTBAvh1j
	 4wxkMfkvZfAsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E495405A4;
	Thu, 31 Dec 2026 15:16:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8933E2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 77B9180BAD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1uH-a3Uc0-p for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3F56F80BA9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.176
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.176;
 helo=smtpcmd15176.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jIGqsto9
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3F56F80BA9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jHtEx8EjR75O9jHtExbnD9; Thu, 31 Dec 2026 16:16:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798730188; bh=QrLdRvi4aIeKyKybcfnXk7Oigva88BXgS4Vv2X+DbJ8=;
 h=From:To:Subject:Date:MIME-Version;
 b=jIGqsto9eDsfTTs6tn9kB94yU9xa3/ISsmpRpkITWegg9N4z1WQ5ppm8GQPTiAdi9
 m531CM08DEIr1V/uKJNjwmKQnyR1JZO6dImWtr6b4MYWOewuuH4p5MQnHTr3pGYipT
 W/svuRFc6DGoFZUm57QvMiKhEgsYlvT5lgP3AwCRDIbTbjMeqHDZgnVPzAMi5R2XXb
 LosqSEAYVHPbDAELGUXkfnpehFA2oC/5u99ET2EYA5Nbigkw+E0ae2qqXXa0/Xqcr6
 VSGv2r2SUM076Q7zlbqVPLmnzL0QFwpVkBt1qwP2/Dsj6r/a29GFkV5C2AzUzzBBkx
 D+h/TFrJUipbw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Alex Michel <alex.michel@wiedemann-group.com>
Date: Thu, 31 Dec 2026 16:16:26 +0100
Message-ID: <20261231151626.2497602-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOi7ZtB0ATtuXo/FS3+sU7jzhHrvoxaWKHD6wVPD9LQEIMxmJiMPe8DQEZaBkvl4DjgfaVZKwtTVculCbFcVKLgKHIOAy7txqvizG2VB0PPwqu+2qO3Y
 7TfuiDYI46BlabkCAD/vgN8mCBLCwQIIJ8/57/tvhjPm7XaBOMHI/CZgDBgoVqR5Ka9O5wd6aU6vGOw8lJPEvGg4T+YR+lhG+GfFc907XyFwDcj5d1K8nHcy
 0KQEBIZgDZkhphfJZNwVmPtPh/RxDdIQXrAazmR4KAJaeJxt/j6hczf24dM8ISzzca4zvrCtczVsmGVIMngdvQ==
Subject: [Buildroot] [PATCH v2] package/libzenoh-pico: fix debug build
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

With BR2_ENABLE_RUNTIME_DEBUG, zenoh-pico is built as a CMake Debug
build, which uses -Werror. With -Ofast, or with -O2 and -O3 without
-fPIC, GCC inlines more functions and gives new warnings:

  src/collections/string.c:208:5: error: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Werror=stringop-truncation]
  src/protocol/codec.c:33:9: error: 'tmp' may be used uninitialized [-Werror=maybe-uninitialized]

The first one is a false positive, because the next line adds the
terminating nul:

  strncpy(dst, src, size - 1);
  dst[size - 1] = '\0';

In the second one, tmp is not set only when decoding fails, and then
the function returns an error.

Which warnings GCC gives depends on its version and on the
optimization level, so remove -Werror. Adding -Wno-error to
CMAKE_C_FLAGS does not work, because zenoh-pico adds its -Werror after
it.

Upstream uses -O0 for debug builds, where GCC does not give these
warnings. We see them since we dropped -O0, which is in 2025.02.x too.

Fixes:
https://autobuild.buildroot.org/results/8aa8ed3ffc547ced61f662709c4bdf2c14a6b0e7

Fixes: 0b785f5b0636 ("package/libzenoh-pico: fix debug+fortify glibc builds")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - remove -Werror from libzenoh-pico.mk instead of adding a patch.
    -Wno-error in CMAKE_C_FLAGS does not work (Thomas)
  - explain the warnings and since when they happen (Thomas)

 package/libzenoh-pico/libzenoh-pico.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/libzenoh-pico/libzenoh-pico.mk b/package/libzenoh-pico/libzenoh-pico.mk
index 6e05ae340c..924a3fd482 100644
--- a/package/libzenoh-pico/libzenoh-pico.mk
+++ b/package/libzenoh-pico/libzenoh-pico.mk
@@ -11,4 +11,11 @@ LIBZENOH_PICO_LICENSE_FILES = LICENSE
 LIBZENOH_PICO_SUPPORTS_IN_SOURCE_BUILD = NO
 LIBZENOH_PICO_INSTALL_STAGING = YES
 
+# Debug builds use -Werror, which fails on warnings that depend on the
+# compiler version and on the optimization level
+define LIBZENOH_PICO_NO_WERROR
+	$(SED) 's/ -Werror / /' $(@D)/CMakeLists.txt
+endef
+LIBZENOH_PICO_POST_PATCH_HOOKS += LIBZENOH_PICO_NO_WERROR
+
 $(eval $(cmake-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
