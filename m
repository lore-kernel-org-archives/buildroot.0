Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3FC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F1bi5XEC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ccu55nXR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0041260B38;
	Thu, 24 Dec 2026 00:01:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YaaZCqZUYHaW; Thu, 24 Dec 2026 00:01:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1293160AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070475;
	b=BvbWZLwGQHdYOT4KnhwZdMg8CVAUCNRETUp9i6Go0ppqi0fclmDzty5pDE9ceYiOjQHf
	 YDMEC1rXmc1Wt+uf1fBGm6juiUI4vmekQxG3jYtYnuWHkCJaWEFKBOzKr6Wa+zlzZ2lWb
	 AWB/WZ87OT0QWFNodHWmzSar4nzoUFuQ5VAYgVXsh9Dfdnf1oUi3YfNKsOBzSqkyPqs5N
	 1tpZoxCPFYl75+IF7PhZ6lJTGGy8W1uoY2HX+TlXNce8tHwTDrprnpRLStJS6F6ZrYTjs
	 Je48SNddUDIwMVFodSPn5Mg+esijlS744iSZ1wXkwsnwFrG5MvfRF1hwE+RMPkMuiZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Vx31U6GdVsTk21bVNzn/4icmxU3eU18k6s24pvPm2cw=;
	b=eEHfWLkv4xTBrHHI/qRPL7wf8cEMeQgHLZ/bSZZq79JgVqr0lLWWLY/crDu50O3niJEC
	 em1q8dJS4164BF5a2ltVFyipkwb5k3Qd/nkiaWMJnST4VvZJ4V1cQiBJ87lYXet7eNeNn
	 E3f/hPXIqDc3GoaQ+6ourc/LhQHQ9Xgs53RV8srQEexSx7pBr9AW81gC7Ei8OvltOzFk6
	 btOaia3hEc7GCQiu6TyF5OqFUzhy/rmGA6oa89WFNp14teoUeAacBJsS3/a4C65n2/Syo
	 smgPlYc8WteXg6KYYdJaK2Jl5Us8GpCGwZtKf+O5lXs90rfAZttDR11QABVOhPRgFew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ccu55nXR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070475;
	bh=Vx31U6GdVsTk21bVNzn/4icmxU3eU18k6s24pvPm2cw=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=F1bi5XECqcrhnfC0+ORk7+9Oixtw4h/3WA5TvN4eIEAsrnWvfXOGKzFeiPHFAJfo3
	 oOGQ4Jro4sfvnTGfI/yEbhWyDOZzAmd9O6Y/xVowWJB6THcyLaXz1tmFtD7TIYIVSf
	 /VgQrEdyJnDlgxIMWEQoQKL+WyeIdE9oO6G0fhAwuIxz6xWkVbJbaf2m14mViIWbSF
	 w44zysX39plQ17JTmV1PMlwTPr6D405ts/H2LFUUrW9MMCBVEkFQeU9ha5sllEfT1T
	 tRcT0m4t5Lms3EcFckKJfnPvZubt1suYc3DQb2mE/v1ST/+9xfXoL7gElI5NjLpTle
	 QXA7OF79Rin9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1293160AB0;
	Thu, 24 Dec 2026 00:01:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE0231A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:01:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C454360AB0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:01:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tsyTdxiNc2Gi for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:01:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25DF6608E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Ccu55nXR
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com
 [IPv6:2607:f8b0:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 25DF6608E0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:01:12 +0000 (UTC)
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce1d6df6071so1234211a12.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798070472; x=1798675272; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gjJZ9uFM2WIjy7kupDGaiVt7KtBdlaYkwxvwhXcdEaM=;
 b=Ccu55nXRievH1njw6j5TKmY41wKhOc03lr8LlnnMqbb7yr+VcsZVmqGst8y3TFEAUV
 CgZrmeS/l7QdNzKzvhYQXPseoaAZe492wDDqEei7VgCf6qiGu666ZMXkThNG9p1MRaD7
 tO7zF9U5ebs/BrrG96jRbUiV1a8wbxjNx33+lXcFio6nA+iwULDu9qNZMF09TsEhMKN1
 uX+mJeSc7nw1R9S5S3DQT/kG4jN59POlvUXEd3f+YhLKNrgDI5QtkHtMe+cOQDyFLffe
 uWbSeifrrbHkozddtzPIj8/gDePrsVEd+Vt9GgftzKywaBBdn9WBhPEXmugIcDdeqmH3
 PU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070472; x=1798675272;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gjJZ9uFM2WIjy7kupDGaiVt7KtBdlaYkwxvwhXcdEaM=;
 b=hTkazLeVc4enUVKnR1RXfvIKGk2LZjnjXB5bdR2DpMgajCiPYntVAI5jIpvgaOyMs1
 Uyt8bRBWsRfEnD7VOURFFahcCsZwsPA489LU5plLZBkP2+EZD64zDZIsg9Cp0MoHqAhk
 O2kvhrH41PCbT2bMv3l5sAAEVPxHu0aygD71EL4OUFOmIG0vpRLTbNe8kqOnDcK5bQYu
 gJG5yIGboyQ/Lj8uyVUtM+Bb/3N6J0ilUnVmnBqg43rbRJ7OZPpwOHNvKBDUao6ezRqa
 pgLEQ4CsMu39N/KY8BcT746i1c1yYPJTrjZEqBMtZzXN+W8XOWcT6f0R1VPWZSqt1O6u
 4AeQ==
X-Gm-Message-State: AB4q+uHxDvQZtTSKVEKFJHg4Lnr2M6IZdWRxbFUYSeIP6uE1rvwspdMI
 w0DbFjgBo79w5EkD2UpOJD19RS8X8IyeDkigSOFgqnIQhnheUgt/BMlUCp+QEIJ8rfI=
X-Gm-Gg: AZFdTZcQIkfXhK86Fc6FEtNRFozssyvaWb7fB7zl+JFi17htgBfzQPCxgnQFleE2A8G
 0LWeNmCk4qxy2ntTMXb/Q6GbgnA/Ed6fNL1TRR52FRizdBwd27l8ROn4Cix9XhBGFx2cg2Y5GDL
 lHa2loz2aqGTZGPRrNtrLUTDrgtedcDxzDWbySH2CSmoBQiWXaVsCCL591BReuFV9CF3mkGHIJE
 WWHWv+tZZbrKaMXkeVaEVWJiqk0/CCjWsA3pgplqrzRe5Fb57XfVCQl66HIyKC0D/Pu1/TQRSOh
 +XLpwpRa3fysNoZR3GI92LKjBbnYCY7OMHqcVgs2vpNAT6DHljQp4ewSKOXZ70hLGB800h+FWaP
 Q+K3ICyrmJP+oGYLC67rBGE6T8B0pp20zkqkB9rR1r7Zc/N8bh61SriRuTzJQp1RMjGJg6b6Ici
 0pN8Vd/8ecM9mfA7OFHMGc0aWbeFgoX21gDdL/kGY7L8VAC0bxrKm8WN6VfIqQYlif4DCeQNtww
 GZ/0lApnPiIXI3/wsV/nWV662TuzIvH0KkKM8UImw46K4VObe6yN6MSPvC/PM8RM1XT0WOfsYW6
 J+W08olSwVTO5Avg58oDq1OkO46g06dE/f8qREejX5zNOepQsLB2xcGbKsjMHi3M0hfTjRQD9w=
 =
X-Received: by 2002:a17:90a:e16:b0:3b9:b6cc:380f with SMTP id
 98e67ed59e1d1-3bbbb7d3e3dmr4292085a91.41.1798070471881; 
 Wed, 23 Dec 2026 16:01:11 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c27e43c6sm23577957a91.12.2026.12.23.16.01.10
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 16:01:11 -0800 (PST)
Date: Thu, 24 Dec 2026 08:01:09 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Message-ID: <ayxgxV60ElW9xJz9@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] Makefile: sanitize target RPATH before stripping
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Running support/scripts/fix-rpath (patchelf) after TARGET_STRIP in
target-finalize leaves uncompacted .shstrtab padding on the first
pass that strip relocates on subsequent passes.

Run target RPATH sanitization before stripping so ELF section tables
are compacted in a single pass across clean and incremental builds.

Signed-off-by: Genkai Zhu <genkai.zhu@rock-chips.com>
Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 Makefile | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/Makefile b/Makefile
index 1eaea2d4..1bb9b4b3 100644
--- a/Makefile
+++ b/Makefile
@@ -777,6 +777,10 @@ endif
 ifneq ($(BR2_ENABLE_DEBUG):$(BR2_STRIP_strip),y:)
 	rm -rf $(TARGET_DIR)/lib/debug $(TARGET_DIR)/usr/lib/debug
 endif
+	@$(call MESSAGE,"Sanitizing RPATH in target tree")
+	PARALLEL_JOBS=$(PARALLEL_JOBS) \
+		PER_PACKAGE_DIR=$(PER_PACKAGE_DIR) \
+		$(TOPDIR)/support/scripts/fix-rpath target
 	$(STRIP_FIND_CMD) | xargs -0 $(STRIPCMD) 2>/dev/null || true
 	$(STRIP_FIND_SPECIAL_LIBS_CMD) | xargs -0 -r $(STRIPCMD) $(STRIP_STRIP_DEBUG) 2>/dev/null || true
 
@@ -794,11 +798,6 @@ endif
 	) >  $(TARGET_DIR)/usr/lib/os-release
 	ln -sf ../usr/lib/os-release $(TARGET_DIR)/etc
 
-	@$(call MESSAGE,"Sanitizing RPATH in target tree")
-	PARALLEL_JOBS=$(PARALLEL_JOBS) \
-		PER_PACKAGE_DIR=$(PER_PACKAGE_DIR) \
-		$(TOPDIR)/support/scripts/fix-rpath target
-
 # For a merged /usr, ensure that /lib, /bin and /sbin and their /usr
 # counterparts are appropriately setup as symlinks ones to the others.
 	@$(call MESSAGE,"Sanity check in overlays $(call qstrip,$(BR2_ROOTFS_OVERLAY))")
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
