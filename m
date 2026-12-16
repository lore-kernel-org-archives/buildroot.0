Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873AA606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d4lzkS7i;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Wd91ZF6s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3688B60B0E;
	Wed, 16 Dec 2026 17:04:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PT_cx-aDsuML; Wed, 16 Dec 2026 17:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 315B560AD8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797440676;
	b=MgRtf2moCkH0iT7K1DskqGhFmavwrCkzgObcLQJG6ZAAWEn3tCg+SikCdy/gnTQHuLZ7
	 wQQSeoQlI6Sa2TGt28HzeSjtRAITzDbXgvNkSMGBuGgpRMckJU9evFUl89Psx2LNNyEAk
	 rSLK7HQeCxUya9Ho1S8LTh0UC4fAOaqCYdi2j5Jtr8IIjmIlCwco5ylDn4Xhu6yyC/Eyn
	 V/3r9iYHDLQ0ZimWAasJD6Nc5DOtqURk5TVEkuQ7SgiU+jClbgbW3VK14yL7+0pGF0RpZ
	 1vORaPA29x1E4Vsm1xUAg+GRkW7SZ4bLkQehAlfJf9p9WzXB/J4oS7FVZPWZhmrlNfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7thjikc1R2KQ4xJhw8vbalZ4u1dWq7Lmr05n9lS7JcA=;
	b=HFkJ6vk0+TFpgmXZWx3Yug3fd77whZfpEd5nfutioz+nz35OZtFolgfsDyzJYXBlQt33
	 5z/8LKh2UbDn0FYLOYZJeup2d44sxW9++eFM//loKl6M+tBRK9UCUZiyIZrrZ0iyXQfSG
	 Du9k4WaaC9PN2wTccLkXRF3ZkGjKgsNalQNMDwweeUgLMNPtaGH/btmrDQ/T6k96A/vCE
	 QNOU7p3O1CJxrWolwuhoYJiGcshc0Qn+tdw7mZ/AvTBUpsy6JcTFfJnLitJ67XgKz6cZb
	 rV+dlPRDcgdVlY8He85L8r28AwAurVNXDQSAA0ycqDHSe5Ztcx/4GUYU1OBDGCqJzlg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Wd91ZF6s;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797440676;
	bh=7thjikc1R2KQ4xJhw8vbalZ4u1dWq7Lmr05n9lS7JcA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d4lzkS7i7DjaavcIIvEZgrV3NgzVOzL9B13zTS+2IwmCit/2PAwv9f+QiBlP3gWqN
	 JHAPvd98t3d4Y4AHNDtQJNW6ft3Md9A5J6Lz0TVzKUr4OV4IEYfh1XagVvCPRqBQ9a
	 S89HGoFUaAE4k9zqWbrRgVs1Bl1VUL9URbXFSeuopVocB/K7OL1bUR60IONJO195AY
	 CWry8HKqhxz4lHmmf2/JcJmI9T1ajo/xe7cC09TDLAMn6lxT2kJCW2QgWkFdlyRyI+
	 qAOV3iwIm00tariDS6/q5RLyRaGdoNeoLuXGUH5w95+AfioPz/tBM9yFx2IUPefu3r
	 MjoJx8y1WNjRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 315B560AD8;
	Wed, 16 Dec 2026 17:04:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C51B25C
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 12B8E60AD8
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4j4nqnTFq82T for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 17:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C97BD605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Wd91ZF6s
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C97BD605FA
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 17:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797440667;
 bh=LwtxKLE6Jmk0QqAnMN/XESzvuhFeQ8LH5WhyYnenpXQ=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=Wd91ZF6sR72AoSW2K/QZfI8R4U6qT9OD+0Ew/4vFAaB9D8YKw55IFJHpVAbF5WnNH
 +ACBPFxHIlI1SZ2vHuzmikHPz2yIXjJ4t6UlkvbggfPJeZXFsZVkgHn5s8Ke7R4dMV
 jHvOnuKLgI/InEDeqru1Z9cxud3kUkgnl/FzOLuYzMLZHHtAUMB9tk1plR89IEVjnW
 f5F1eWYIcCT3wvFfABMHRbDq9vDZaLpLlTxyADAXx28M+OnehtA9WjnPRkhV+P4DGG
 F53XqiNINZdJz48Kp+4dk4LHxEkwBKG5UH+hoKE3WbmIlfwoc3wxjnWKDOzoBdyfsQ
 m9nA3reXVGFKA==
X-KAS-Sym: v3:f51bdf72230551df:FdxBzZFCY+YFLgNSKva+AExbxPKPFu6UMX0NjhX8j7TDx
 7jxQ01aK7z49mfHMkeTJW/caL2OLeXAHm610YSlHuhSbewm2baQSbzoL7gmGuyJdH5FRUnpqbo2
 QlLkYfiGf0/Hn5Cx9eaAfgY2HRfqMMlGappQlCEAwLO4dxrUTHjnZL74Razn5+5ZNs+sstOGl40
 BTY1Lt7d6F4KL1oS3G5Ga2WbhD23hp0cDmGly78pc68jy9CEeRthZgdWWqw9/2MRjhDI+UL8JhO
 XSSlfGDksPrhnweNHITakO+9/ITbvmxGiksJmbsCvGQjXpX4qirNtQcN4PafshgpaXAP1c6g==:
 fOlctGW9PUBY3TZPznX8k22UIfzEno7sY2Jw6FPmkJjv1BdoFQBnR7fArSBfbDLyd/VHRc1UUfJ
 k3MTvhx6LkNwkfnqCbYKpP2h+YuC4mRh+cg/uE0/6lyoMMMvLAS3OMSESR6VDlRgUuO5PrOZ0J7
 1AjSd2esL+6d9oAC5JdSeYgV92NJcKwE0w7XYkwjgmcCoXVtJCu7dAHsn5pbgMXoqqxIHDKDPs/
 idnXXAsDhrDFcEcyRV4PVPe7ydwVOqqcsmn+rlnLfA/CF72YAWylxg/FHAsF0PwO04GBEwaMfru
 S/q536LiZJRSVb6pnQBxJkRJ9hxnDAKA6dIO7ZezuzCwEA5XmGzj+ygwEjJxETY0sFVDtD3fwA8
 zCRQyR8Ga60o2XRB3Ersk4VcXlk9okqGjvJbKdgd0JS4DZT6b6Y3aGq3f30+UsnHuCoV+ljmLZI
 BtpFI7WDtk5ZGyfhIDQUa0AvyCa0hR0AOBjSB9XC5ILmxjw0cBPkVJeDm6zqrkCkE+5tL9J63k6
 4q/pSYZiQguNqvQK24zs8eJb/mrw8ZhhKRcIebP9fakHLArm0kMGVwn5Zlg3wjS0SkDa8Y9wSNy
 EVix
Received: from fli4l.lan.fli4l (p5b3a0457.dip0.t-ipconnect.de [91.58.4.87])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id DF4AFA4C42D7
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 18:04:27 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:56774)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xdsQV-000000006Pk-21Je
 for buildroot@buildroot.org; Wed, 16 Dec 2026 18:04:27 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed, 16 Dec 2026 18:04:27 +0100
Message-ID: <20261216170427.105229-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216170427.105229-1-bernd@kuhls.net>
References: <20261216170427.105229-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 2/2] package/kodi-pvr-waipu: bump version to
 22.11.0-Piers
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/flubshi/pvr.waipu/releases/tag/22.11.0-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-waipu/kodi-pvr-waipu.hash | 2 +-
 package/kodi-pvr-waipu/kodi-pvr-waipu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
index d0f7c79110..24d714d566 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  569b2d77603427ea1d24c2f7689be0e33ddfb908ced7369b420fdea2c8213c59  kodi-pvr-waipu-22.10.5-Piers.tar.gz
+sha256  c19dfc78d26b9255b4650f6e705d4af46a4c5f4cb6fc0c0a1961ea5609f8285a  kodi-pvr-waipu-22.11.0-Piers.tar.gz
 sha256  4202d4fb329f58c83ba921b56d7071e37f7df3f15b3820a3a04ef8eee49f54d2  pvr.waipu/LICENSE.txt
diff --git a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
index 84ca4e0fa9..0c6583073a 100644
--- a/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
+++ b/package/kodi-pvr-waipu/kodi-pvr-waipu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_WAIPU_VERSION = 22.10.5-Piers
+KODI_PVR_WAIPU_VERSION = 22.11.0-Piers
 KODI_PVR_WAIPU_SITE = $(call github,flubshi,pvr.waipu,$(KODI_PVR_WAIPU_VERSION))
 KODI_PVR_WAIPU_LICENSE = GPL-2.0+
 KODI_PVR_WAIPU_LICENSE_FILES = pvr.waipu/LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
