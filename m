Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00303606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Wwv4BSPM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GphGTBNo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7FA54055E;
	Wed, 23 Dec 2026 11:48:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NUcL99vzSVBZ; Wed, 23 Dec 2026 11:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E977F4046D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026515;
	b=D9ezQ9Bm5oi2AgdBvwZMf9lTHMvoUj/EQoXffmWIsud4+85JuQ+RC4WuSefemPHRdVOO
	 qT8Mb4GjDoQgvtIyw/RC9/k5ddqIg6p+VkupJ8btT5ZDMP9XK7SooFxg4JVFT09FmwGdf
	 vkRvvhJwDmA/Rf9v2BH9ZntO48/P7hEtOgvLBaQIzExhU/tkaKJ7r4F0ntXoXPqdF6g4N
	 y7nK461oRZnBABDVdjZkJIOBcqFI5osQLxAWpE8o/A45YfIDkDnRR/dUiSlKDk/M7j+Go
	 Qwicdn+PgKGN3AyATct+e57pkdJuBfb39TC/DCmRrSaSAfK+Gv9CA6obtYYKZ4gT8tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FtxL0+CTeqgjta1bfMvR9IDxElzCAyQFpjbUQWbiLd0=;
	b=Z1/4w8FKedKbsQYrP/WbiR/odJuZvT/+gl8x6IaA6F+nxa8W9IJEiz2TOYqEkwT7upLr
	 gMb9lwqRVJJdZrzYNTJiTvQUQmnb1RJR8Vrx9YzwuhCB//NVSKUh1l4WIeLH7b3STg+C+
	 K4Ui+G58WERA+hoCEdlT4LLq8GfoSuDx2F/mJyS1qz5HFqgwcLbKVR8dZ/lcQqD3xuwar
	 9RInGitz6+m3ycpA94Ueq3nEhCavLqHC25fl/SmK4nTYQNgZ7Fc3sWSE3UqzL+6fLOhOw
	 n/6IYb6WUscdpnY5sLtD6D4N9iD32ExUmiJ5YPJ2FZ9Ien3Inl01m7/UP9CQ0xz0K5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798026515;
	bh=FtxL0+CTeqgjta1bfMvR9IDxElzCAyQFpjbUQWbiLd0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Wwv4BSPMQ+XfwaYBAqeSbvLKzH8wbTb3a5Na7QnuW/IN7DIfDG5g0R7iJGaDcEpvp
	 xQYl2iwVQguIKKUx2mFG2XRYfSoMbpkWjMaZBpor15rSr5Dh2Gsly/BqmzKMiq/t1U
	 +K7g9KABAnzS2i9NdnBm7snaRPU3zL4Gxx85r/0DL48Ej5gcQ4CyMimQybqKuSVhpp
	 BLbOu8/m00YfB3Z91bynGzwfHxEpjN2C4bohbHaXLi/zCixvzSh46YTlME/IbEFpYE
	 OKmwOC13nnmsebh/MsD2rHV5qJE8437nfJtU+kzatZehkQpvN6jbJsrW0Mwl/cNtB/
	 5SlJxZEGIqbdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E977F4046D;
	Wed, 23 Dec 2026 11:48:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AD312F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:48:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E56ED606A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pvVNkPbytx8O for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:48:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA66860601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52d; helo=mail-ed1-x52d.google.com;
 envelope-from=shirokovalexs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=GphGTBNo
Received: from mail-ed1-x52d.google.com (mail-ed1-x52d.google.com
 [IPv6:2a00:1450:4864:20::52d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA66860601
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:48:31 +0000 (UTC)
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-6d1cbe8fcc8so2393568a12.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 03:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798026510; x=1798631310; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZVIE9cnQrsNr98f/blqA6H6nsHW8WhnAILZqZavW7ts=;
 b=GphGTBNo2SlJFwI/38+44AbjFQ71fEdeJcpy1+h4UrVh59GnFzBeObQzdGhhk0CrfW
 GUYM/zFUg53rI3y+CfyH1XXOxsw63VbRjNNuqZ7md9gu4wvU/9JStGHEALWVJqEMBTvX
 SMLgFp1NJcw2JZYy+ywhldo+UgS5JaSmJF2wtjSvF+9iVdnFzyNc9z4dF6HwVHWmAOxy
 HXfM8Wb0DWIBykPNE+zPeLLJZ57uOgD9UKfTJBEVApwqW6XPmRagY/pbdS0/lxPJHpwS
 +DZQdWYOUZ0KA3zGKgCWNovgUu19gtOuVsDq6G5ihhjsMdF7sifhMualxtGM0ZmTagfb
 +zoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026510; x=1798631310;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZVIE9cnQrsNr98f/blqA6H6nsHW8WhnAILZqZavW7ts=;
 b=Ffx9KbIqboH9bo+Vievx843y6eqIvX59Zc8A5wCtac4FA73OvOptb8Vn/8Xiu3e0zG
 sEABeiH7bz3p6a6xmg5k0uDMTuSQ/6QYcxz92uQ2Y/4FXqdvdwSycX44sE+5gHbatKTZ
 Xs94kq1eNu4gsRc/4kryr65j96pvDALRuLA+CRiacN1u2GMOSqJHwV99L82oX0uZpRFv
 O3Galkcm6Cn+8GS3MbSw5WS4o5bJNANJi3dfEUFB7/kqmYWmaGe9PL9sMmlMGNgjNx6p
 Q8D1Vez1B/0h06X29ZRI4K97HZXIz8xnCkz83het+riyeoyPCPB2sQFHzBVf3D+vYK0q
 AYRA==
X-Gm-Message-State: AB4q+uHnwqLIw4MeNUfhx2fBYZRGitXhCj/DiuK7jDbp8hzh5KF32V6t
 PMV5NOCAktF65oymrNKm7CiO9e/giuiykfC5cpaRZ7JjoVRE8DAX4413Zj48
X-Gm-Gg: AZFdTZcyCEgsIuMMexX6CIP6brhPPCWfPCTKtNGzW0y2a+YHh2UibB0mlwV0yQQs0++
 GyDz2w3zlkYFLMczpCdNgUeKaJ4lA1Mcx5gbCTYxxupTccCS0nMjFHt+C0treTwo2oGAQZyq5Wg
 l9ybxFsmivILWUcmM73GpmDE/1Apx9mIzfLivBtFfwn9d3kSNFYMFfGWpbWVjS0i1aNqzKiUN2q
 vD43CgBpO+wbqg2+SEGF8Df4RHU6gBNrerutB1doK9EvlCsGJUIFEKaYqzF86f+bQ17mtY7xJW7
 wBux8HlpIVs680PFlmLc3WAHVAwmqGtzCiQwmaM7OLKB93LZHemd1Wiqb8q6la45H643R4B3cEu
 lGIm7mtSBA0/jSiHe01/7/h6y3dkz4CRk0+hsrBM5QflcGOFUac8lWl3SOl23q1nifiZkBDDIDz
 Af91pFOQVpNV/0xKpzmivxVF/yJY7E7Eq9cqf8D37+NhK+PU80NsZTGMMhcsG9Ql2tTg81HVcSg
 gT+hn+k6rjHQQftw6dT8Gp8Fcpgx7vfmSSx/1u3Ks0zgWXgoPP/KH0Ym/h6SCZB3xCTsEf05Jny
 pi8RTa0t21Ry58PiXuE03xs8erOEmEL6Yxnp4H3ixXkePMLgrR8eP3BusZEV3DqFZFHpGq0+
X-Received: by 2002:a17:907:3e99:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c59ea7d0c5amr421312866b.8.1798026509666; 
 Wed, 23 Dec 2026 03:48:29 -0800 (PST)
Received: from devhost1 (77-236-0-65.static.play.pl. [77.236.0.65])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm324064266b.66.2026.12.23.03.48.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:48:29 -0800 (PST)
From: Alexander Shirokov <shirokovalexs@gmail.com>
To: buildroot@buildroot.org
Cc: Alexander Shirokov <shirokovalexs@gmail.com>
Date: Wed, 23 Dec 2026 12:48:18 +0100
Message-ID: <20261223114826.562559-1-shirokovalexs@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/zellij: bump to version 0.46.2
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog: https://github.com/zellij-org/zellij/blob/v0.46.2/CHANGELOG.md

Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>
---
 package/zellij/zellij.hash | 2 +-
 package/zellij/zellij.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/zellij/zellij.hash b/package/zellij/zellij.hash
index 599772e454..f65150a15c 100644
--- a/package/zellij/zellij.hash
+++ b/package/zellij/zellij.hash
@@ -1,3 +1,3 @@
 # Locally generated
-sha256  9ca1c4cb38a883608cd88856b640035e24f07e8ec882efa1fa3c12d72951013b  zellij-0.46.1-cargo6.tar.gz
+sha256  102d65ca396217b3292c99c33e79a05ce5f18b37b2eb8ae2cfbdc08590946578  zellij-0.46.2-cargo6.tar.gz
 sha256  9aa6c363b18a48eeecbffe13ff390c76ede2c90eb37ba17dfbbaffc42892d87d  LICENSE.md
diff --git a/package/zellij/zellij.mk b/package/zellij/zellij.mk
index 8fcd8582d6..e3ad47eaff 100644
--- a/package/zellij/zellij.mk
+++ b/package/zellij/zellij.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ZELLIJ_VERSION = 0.46.1
+ZELLIJ_VERSION = 0.46.2
 ZELLIJ_SITE = $(call github,zellij-org,zellij,v$(ZELLIJ_VERSION))
 ZELLIJ_LICENSE = MIT
 ZELLIJ_LICENSE_FILES = LICENSE.md
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
