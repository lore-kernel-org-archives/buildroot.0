Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BFB606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 11:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rM1jGJun
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D6B3B406DB;
	Fri,  1 Jan 2027 11:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Uear-Juc2xb4; Fri,  1 Jan 2027 11:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0121C40692
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798802299;
	b=qHrdFSZ8YbcPwMgIetKGTitlW0WfBbRtZ2fGJDtMvikp7cGq+vkYXJT/tZ6TBBRK9nY7
	 M7gu4vARsnFaQJ04L8UHQSUafDBIvZHo0gXg+ov8I7d4JYjeaSeBn/SM/VZ6UoWPBnzw5
	 I02g2KzLZT2wzWg1obLLMVYysXZcenZiRQ5dY3MdsSb+jYGCZpjdnYPSJlWVMZOC49K6e
	 Mh8FKNW6qXAhIBHSbVKpH+GIxCcBpGyHAeJ7XIxdz/M0jQkgdo1DaV9Ucd8Zxp1967zgp
	 STFbVLFwB15BBwFgJnb7hGIwFqL1eCPUQtyPyq8cMl5Cgtaqb35RABQH0B+5E73kCgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798802299;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=WN5qIQpoImEMPYwfiJFzAd1Gi+mEHSOtWZM+Z6vcleA=;
	b=dyQeYPhRBVAcomVDR7aqsZDgMNfHtNCX0hx1FYdo4w/K4j8xPkLI2ZxeCeTaCP7+NIt4
	 CP90yrh44tDjlv7Mix9U7uZiF6gUi6Dovi3XNJCqzweG741fT9RX3rX8tBwCApO71Fndn
	 5sICTNCyfDe52nzHdoT3kQlArte5fl8tT5EcSKQHoEFC1rhbsvQOklBYZDTXD/ENlDwHb
	 jTtQU+Nxz1NRzRDX2x+p71jbhLjpb58GbRerrTWWHE9tMsC5AOIvpy18OjSqKRqD6Jo5B
	 C4GqEXrKBD9dPyrF/3jjpMMt/e5d/eTllCIFWcdvtEQBYa8BVmyyzmbXFEMI2XTwn8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798802299;
	bh=WN5qIQpoImEMPYwfiJFzAd1Gi+mEHSOtWZM+Z6vcleA=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=rM1jGJunWXDf+Hz8XdCZE/Tztc7JHAu4v5GjaMLAJ6OcYQaqt61magbgMpah9GIEg
	 YxKmVATULXu5oylaWwNBa7jUxjHsyxCq1WFneHXOdqJnyY+Lz2S3mMtKG9g1hSYOfF
	 x7h/99ChXoyPeK6kQZIE+aSx5/gqGigmJKAV8WLpi4/8JuTLRr35mM9fEeiQm/djBb
	 7Zmmm9ZDfPmMC2JRUV9KYxOzMpWwjX2DCS0Cz3DKC1XAG15lh+W8jk9NqKmT6BRVMR
	 vHs459N5q4E5ky/TN3jf3EtdAV+dNnbeSGPgMOXdk1l2llvEf1nweTXej3uLfhXr/4
	 281P0o1exUPeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0121C40692;
	Fri,  1 Jan 2027 11:18:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12C19DC7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0CF4060877
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ImQ8J7ctv9J4 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 11:18:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 05F96608B4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05F96608B4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 11:18:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 53A421A03A0;
 Fri,  1 Jan 2027 11:18:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 22969608D0;
 Fri,  1 Jan 2027 11:18:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1CFE811550051; Fri, 01 Jan 2027 12:18:13 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Fri,  1 Jan 2027 12:18:10 +0100
Message-ID: <20270101111811.973991-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/gcc: disable libstdc++ backtrace on
 FDPIC with GCC 14
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libbacktrace in GCC 14 does not support FDPIC: its elf.c assumes that
dl_phdr_info::dlpi_addr is an integer, while on ARM FDPIC it is a
struct elf32_fdpic_loadaddr. When C++ support is enabled on an ARM FDPIC
target, building libstdc++'s bundled libbacktrace fails with:

  elf.c:7387:62: error: incompatible type for argument 6 of 'elf_add'
    ...
    expected 'uintptr_t' {aka 'unsigned int'} but argument is of type
    'struct elf32_fdpic_loadaddr'

This has been fixed upstream in GCC 15 by commit c6803cdaba7
("libbacktrace: support FDPIC"), but GCC 14 does not have this support.
Pass --disable-libstdcxx-backtrace to gcc-final when building for FDPIC
with GCC 14, which disables <stacktrace> support in libstdc++ and avoids
building the incompatible libbacktrace code.

GCC 15 and 16 already contain the upstream fix, so they keep libbacktrace
enabled.

Fixes: https://autobuild.buildroot.org/results/c2b23243eba612f04b1d5226ae1f3ea6147ac144/
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/gcc/gcc-final/gcc-final.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/gcc/gcc-final/gcc-final.mk b/package/gcc/gcc-final/gcc-final.mk
index 97a64ae2fa..72ece6c77a 100644
--- a/package/gcc/gcc-final/gcc-final.mk
+++ b/package/gcc/gcc-final/gcc-final.mk
@@ -101,6 +101,12 @@ else
 HOST_GCC_FINAL_CONF_OPTS += --disable-libgomp
 endif
 
+# libbacktrace in GCC 14 does not support FDPIC; fixed upstream in
+# GCC 15 by c6803cdaba7 ("libbacktrace: support FDPIC").
+ifeq ($(BR2_BINFMT_FDPIC):$(BR2_TOOLCHAIN_GCC_AT_LEAST_15),y:)
+HOST_GCC_FINAL_CONF_OPTS += --disable-libstdcxx-backtrace
+endif
+
 # End with user-provided options, so that they can override previously
 # defined options.
 HOST_GCC_FINAL_CONF_OPTS += \
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
