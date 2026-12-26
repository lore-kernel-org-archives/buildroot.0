Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11257606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mTHyy1hC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M27ZB77Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D6B284055E;
	Sat, 26 Dec 2026 15:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oivzAwi4rvvX; Sat, 26 Dec 2026 15:01:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 11FD240568
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798297290;
	b=o5UYbxnT9tB1LcqEtJeKn0ZUQ/HWc2UL5yiYdy+0dnm8CRkHN912dEdzbv51ieSOuaaw
	 kVK2UVLrZcZ4qNI0NKCPRZ2MqCs5Y1hAS6ry0xtJ+iTKUdqRbMMOH3IJMTagBY0tv6pQK
	 CyWxVYSs2i0sgQlNGjtER4xgkWziPmoqkO9vqfcO8bqAtEvxPmHmpBgPcE5DE+dqpZkSV
	 DlQ+ZzhyurrK/apGA1gQBdaZ1Ca3oAU3SraEYbRkqrx9IyK74RY2FruKNkj8T8kO/d5PV
	 yjSpVut4cWTvaVrLu4ZzyKbppfAha0BrIJy200wX5CYhzxeGDPw6zFl5vXq29uFG6EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798297290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sufU1iOJs05pMpYOzdKGz36CKva7oZL9JYTnb9ZbcXA=;
	b=lA0DCzT9WdsyJ5Jws0C8ZuC1miHvjW+Q2CpOwIHsdnG/LeS+ESaFyClndq97+iy0WcCE
	 vINKRxo1FsNOjOOY7SjodkAkWYsPNkQpKgedupSE/KJkvSyU/KMlHqu8zNHGSRT1Ja/qo
	 fYaU9x+fVohThukCFMxfk/lwDn2TL6bni+cxk3l9LFWdCh9J83Fei5tmEooyw3x0b/FWh
	 ihkShETB6RiTswm8LNJEqSrAi4aB0P6GVoVWzMpoIagWbDLuEPdwboIfyXeMYzu8xi3lY
	 HxN5AKNo5z0oS7wlDVckK+rHoA23jsphbdoISCJj1LrV59xxvMFbbT2HZlxJQoNTsFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798297290;
	bh=sufU1iOJs05pMpYOzdKGz36CKva7oZL9JYTnb9ZbcXA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=mTHyy1hCKKxMgUvtsfmv6M50pre4Gtbye4H1kNBG+fXibPssigedsFXO6cIFowkeV
	 bxiRs352NZPvggMbNUd0LLWZcYo79V51DXOC0HVP3Sf3N3V5/rMbMBTVBCZy8X3aJY
	 bisn8XDdRXgYrR9KtkaWiqz2pZXGeuAfgcAefppoAcjM9V2/7oO38ZTM3hZhfBhYKe
	 x9N0AqjioJDHL8NYQswNjC/PZWYmWTmDL3h9wXIbLxV/v7dvhHNRk/Q8veCLCvY/y7
	 e0dM29TBGZS5zd17hRbvByOzaYnEsQ3UZF00uAwxf9gZlOcXkEqSZkwJblGxn/Cldn
	 ouW7Z7P6JLysg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11FD240568;
	Sat, 26 Dec 2026 15:01:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BA6075
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5184F809B7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cHXOt342QOU2 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:01:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 65AAD8071B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22e; helo=mail-lj1-x22e.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=M27ZB77Q
Received: from mail-lj1-x22e.google.com (mail-lj1-x22e.google.com
 [IPv6:2a00:1450:4864:20::22e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65AAD8071B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:01:25 +0000 (UTC)
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-3c50f9a4c51so11700221fa.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 07:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798297284; x=1798902084; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3vaUMEokZDDxcHHFH0TnJYN1SpKN91dGndsZP0knKPU=;
 b=M27ZB77QF0YUpxOUE/dm3aHlQ0y8A3lK+THZ4LdCYOTpRQioD2YQi8EOSCPbib/GFJ
 qTaJ4M4uefRtXY+iidaf0nK631JWxJoGbV7u7Bx9g0QnW2khH0KHmGcDmC7u3PLEIs/U
 FsLZyN73im7n+DuvhTSHEd+4SRM9SB1yzmzuih7Bnhbmfnao5kAUHxw1UUmpXk+sNwL5
 gkk+EGVyR0cROKbY7zwiwbh6Xu5RARVjpaqVRrHNuN+O1M6z2VTzp0XRQ+GS4lVa5n2R
 lp6gXqO/pVp6BGAd+0ck5cHDt3IZNhlmXSxj5eal7mKlccVuD+dihRHpFEx0kFmbwtWD
 a2Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798297284; x=1798902084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3vaUMEokZDDxcHHFH0TnJYN1SpKN91dGndsZP0knKPU=;
 b=KuP0eKQgVQYyHC+0G+O2nTP7/RG2gvYBycnmlZ5k8CTwoOLusDa8Bj8tYaFeTmFd65
 X2CqsCtkODtFO+BqN8VM5eB7c22Y0zmlkUYWDymbc9k1EgJ12pAFIQ0YatBzR/r3zuAx
 i0euN37hiSob/yK72HURdKK4dP7QOAzL09vFdC3SWo7AKzV/ETbaP/6Tr9l22QhuPoSS
 UJaZ3rZ2xsNeD4nJsB/zYDbtviaS3iwNq8plzC6CqqtNOza2KnPVJMyrMnW/0HIu/rq4
 pORaJA5mLLR3mKrrjIXFadvnmiT/ufqxn96DCQDH+pIX5hkVXylxWnQzHaxkWNtrHeR/
 gBOw==
X-Gm-Message-State: AB4q+uFgOMv+2s1aRy3xToOioELYP96d6L9D/LHrBW2lxxnL+GPmpBn+
 jrlM4VUnq+qLobJXJjPSj32WbheqhfWuE73wPq/JGk5uV0X54jxbjULHDj/Yjt1N
X-Gm-Gg: AZFdTZf3Y6uufL5gtHbxN6+84dhsMTStE0noQtHs6qj5pU4d+uGbbGhezWgIV+WdTZ0
 1ZGzfXjN4DfFtpAvi8sGUA5dso8GILWOPZwsxJJj1nyH1STo9jA0bSYvxAcIINcrqxnSrjGB124
 0oMz6gj6mOv0ONolT5qN3kzXIE29uXLSyoTYp+zoGbQJj/IhLXXfxEnJQBzGJYPhavwGeRw3v67
 uQ8HlujvJ59B9jbEEKj2Rx+qlEbdOUHFeAcvyyaCouCZCFevg/YQwCe/SXUgoGjjf+7N2S20k6y
 se4G6UcvSd0NgAbIssFCmLrNc7lTk9pBPrAD09cbuejZT4aKMUshXxmmCFD6OxKLkmR+KZTreHm
 pxiOijSE1cSV9gXlq7I44GK7ZFvcW5I7+EYVK8iPKpa/pdltZSGzj1coivQSQ2pDbwGLCOPDcew
 1bM3Yrl7Q2UyJQ7RKgUblvYRDb7jBz3IBfeGoWkvWKrxFgbMjsF20Bik3wPn/ufkxQPuMI/Nigf
 v2aX50JrglAgqGkEehnN/mV+LFaRJ5tV3WjxlcDuTps7HJzaShGszn9kOAWnHSPZjUwG6laTi5y
 ULTDLJ/7doErS2qDgApg1f5UarBDBuQbIQVhqd7uB7Uq
X-Received: by 2002:a05:651c:a161:b0:3b0:2810:8c45 with SMTP id
 38308e7fff4ca-3c253b5bbb9mr36188221fa.10.1798297283561; 
 Sat, 26 Dec 2026 07:01:23 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 38308e7fff4ca-3be4b27baf0sm52580641fa.16.2026.12.26.07.01.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 07:01:22 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 18:00:05 +0300
Message-ID: <20261226150106.543819-3-geomatsi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226150106.543819-1-geomatsi@gmail.com>
References: <20261226150106.543819-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] DEVELOPERS: update package list for Sergey
 Matyukevich
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I no longer work on WiFi stack and early ARM boot code.
So drop those items from my watch list.

Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>
---
 DEVELOPERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/DEVELOPERS b/DEVELOPERS
index 814a09296c..c90aafceef 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3162,7 +3162,6 @@ F:	package/basu/
 F:	package/sdbus-cpp/
 
 N:	Sergey Matyukevich <geomatsi@gmail.com>
-F:	boot/arm-trusted-firmware/
 F:	board/linksprite/pcduino
 F:	board/orangepi/orangepi-5-plus
 F:	board/orangepi/orangepi-zero
@@ -3178,9 +3177,7 @@ F:	configs/orangepi_zero_defconfig
 F:	configs/orangepi_zero_plus2_defconfig
 F:	configs/orangepi_zero2w_defconfig
 F:	package/armbian-firmware/
-F:	package/hostapd/
 F:	package/rtl8189fs/
-F:	package/wpa_supplicant/
 F:	package/xr819-xradio/
 
 N:	Sergio Prado <sergio.prado@e-labworks.com>
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
