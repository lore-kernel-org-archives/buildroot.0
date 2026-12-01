Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E5D606A335
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=heVlx+b2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVRrd45n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 699374073F;
	Tue,  1 Dec 2026 00:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VE2-bO6GT5mV; Tue,  1 Dec 2026 00:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9AF0F4073A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084430;
	b=csce7QfC1SYuHdt1CmlNPEBY0y+ANqHWd+KhP8Xxe8iHClB9GkxvSrJo/bRY5Hj8tOVN
	 USZq73U5qpCjBvqdEoQugWnF7JnVGlAX4XEw64q6AQpCYKo0cwYE4Jm4rS6JG2NKuaUkm
	 2H6MqA9O7K7cNc68czqZ09WvCRg2IocJCd+P7wBig4dfsnijuBQPORgdqwJ98Aah4cVz6
	 YaD5L/K3GJCGVyKHcVERjn/VfQMFBuwI3YEEDHSk214jsOPmVUKcPtb1VLhA8Go0W+V+p
	 IcgSWhzW9/1PsAInZwTpwCT5+/1y5mn8OpzdAbmHutLZp8tdobdODAC5vtsiqmIpUtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TbgSwkaIX1EW18/5Ge7YVOUusTO7pb1pMSvUvkOwa+E=;
	b=iYW0e7xqpdrvBoaqtKK2bfshfyRFh+/LyBZelFJtLOdoZL5PSf4CMGxOZUyk2zzHpmMG
	 U0QaaoGRapBnVGzWxHzfHVGPrIgmhhr6yButxTlKJ4f5SzIYFIxrqiP9Vzj56IcOodd7h
	 ytwu7ArRQ0fnHNjIA50UT9IkrcY0oONWj0ss2PTZKH7p+scKLxjeTRcg3Mm4JeWDKfIGi
	 pQQcQAAKjUyvawT0nBpQMADdTPZxr7uMABvXD95a+C81Bto0vOeu2n2TQw2fYvyXylMES
	 /MQeswt8xQ5RXuVeKyAE9+6hgFCQXJ3jRORStNm8kBnG4M1SJsNOD9ydFLBcZiQrpKQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084430;
	bh=TbgSwkaIX1EW18/5Ge7YVOUusTO7pb1pMSvUvkOwa+E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=heVlx+b2/VmZWL73/UBnQgTigPsVHq4ZzrclAbFKhLNWxx25zEWl+8Xgms2cAUrLL
	 dSYxFwFxc41hs2kM7XOzSmhZlSzupHHaT04yldYWSK0xKiSeToix5jzi+eeoC3CHwn
	 sNfu8UrHHJXJP090Ndni/ZcNvHHEcNR8SjRCBWEpnqo4JZ81mLNKNxdNnRBGRFTWlf
	 4SNo+KyeuucyQU6u1j5mHipbpeOeacry//xwMo1xAjf86cWx26SpJs/kw8UNAr8V+J
	 QYGXGxLGWSkjuAU39EXeSSByq1KubNWz8+tu1qjAabSJeFGbHqHDD35HfWP1CF6CUZ
	 sqB+t5fT//CGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AF0F4073A;
	Tue,  1 Dec 2026 00:20:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DB93D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3709680F61
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RkSRKnIZeLF3 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4DCCE80F5E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yVRrd45n
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4DCCE80F5E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:28 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-702dedeb70dso6449976eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084427; x=1796689227; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gga8i6jyfbDbLOH/c9yrjAMOlL8XiqJ1Y6D46BCbkpw=;
 b=yVRrd45nQ2Zw6IO7gXILFY1WFHh+Rfy75QiiP52BQNfDmzFQ51ygpjRIyHET/NGOw4
 +7HpgrivX9ChvOQkYzQg2ykNXsFvNzvihY3VsjWMAzq+1E29vTUmDymrxvwBsl+CJABU
 Om1igYTnDQvA0EGaBjle7LCrY1OQML3Oi3iU/0eHSSIZ91Z7ecOuIM/GblYMgVQRTMgq
 Ai88jOhOaGOXgWc2HHJ7GI1hNRATgRrsMBf5ei4KtULme62zgJHKqWFV9YNmVHRD3WJH
 WJ6b6307nlDON6lQ9awDHMT+vxIrReAkmGgcokC6+O+3JWLuXcx2zCOiACfHhDwTrOZF
 DFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084427; x=1796689227;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gga8i6jyfbDbLOH/c9yrjAMOlL8XiqJ1Y6D46BCbkpw=;
 b=wjqyLbyJaiAwOQ0SZWwsnGfpKe0ZzY1f7oaWtpCJHaD1OiJxBr5pnAbQHNmKfuG9SF
 MmNIPrXYhuAyHQrI435D/0isIJ6uD71nsJ5ljUpXcPRpfcAW0XAUGLDIYqszOXIknZay
 0LFBUBsfNkg+4/q/uPqzvwtUAm+WYBqdgK+PiskJ3U3D5T6kn14ao8JA1+XT10oWsT9f
 VW4x0B4FsJNE+bPFHqdcjmgyOa/mc09N75UxjthGw1hZBT0gnFwXB/fVRq4EAA23RK/0
 ZZNotpd9jFk2GMUt5UD3E8w5mx9wFqC+Wm3nWFagEfdTZLpBdFizsM/8eWFQaxmg80KY
 jcMQ==
X-Gm-Message-State: APuU4Z8d75kKjHAi/7GOZt8z7EAi487vndyMOExl2jQ4OKvf+Cwgxqso
 v6Os7GUqwFYTmU9huI2PTZsT6iuvpolg9OJy49ghfFga7f0+GLe3rbTwIask0fgJ
X-Gm-Gg: AZFdTZdWlq3YAiZSAQZw4ouFnPhEe2ZtAqYIXR6dxnYo1yJ4sI+8306JejuVn5QA5o9
 2d5eu8T/qTzm4xOaNCkwRJxxgmkBgPKZt9ENoczFYuBL740DnUyj5Oa2MNI4+hOzuPNxStwknN7
 VnzuxqNvuGB/xfP3rTOgRK6YemN2vPSo28KWiVb01y9xc7A3+jkfjcLcJfFAtKA4Tmiap48yHFS
 ItCdSejr38jJ1EGFszO4LyxemhtIzWQ8zJpA1gWAnMk8aGpqYHfeheuwARKBYDXEfYXDspTP3uF
 U1i0u3ZOecr4FO7uY3WJkHG1lP0Aov5o2T4KUzhtRAoBK/HtzsGI9VR6HS9ebWPZr7jWBsOmyTM
 9yXd4avVAxDxTmqtLUive3OUNhExJaRDw4gULx4yPiSuzWkkKFCPpXtJn89wjVs46L4qMfTH61b
 FXDnAJVaCVgiw6FaK7wIfA8tRPVxg2IT5nSdT3/MJExqTarNwuaQ81KC0suorJLtndh+SKCU8Dz
 zkIZJspqxEyBtgcLNVYmrk32ZhSOhUwz60d8T+rtAokSXzsNBciLy8oBtWtYgiFLO74AKi5exoJ
 iB7F3ORfUYaWUMd8UqNq8/0Q9Y/n0I7YtbdovJi/UZzPmJzD/N6B0qZj1VHq/Hfa9YH5sfNccMi
 C50Vgw+SaY891lVvj46kHGgYLmVsPaDMoLPzmwsjxw36s1GbUue2I21luDUwErCcyvUGIg+UphY
 2ECmv+RWJrTVxJC8ggFSPmmq0p5Ny7mMekMKcQTus1uw1RL01kXXEVvU8rmSxBXfOztkvqH8FCf
 VGx9EAD7HIo188DE4ODCqMZnQ==
X-Received: by 2002:a05:6820:a64c:10b0:71b:16dd:fc27 with SMTP id
 006d021491bc7-71b394f985amr22268687eaf.53.1796084427034; 
 Mon, 30 Nov 2026 16:20:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:19:57 -0700
Message-ID: <20261201002025.1461003-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-beniget: bump to version 0.5.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Guillaume William Brs <guillaume.bressaix@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-beniget/python-beniget.hash | 4 ++--
 package/python-beniget/python-beniget.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-beniget/python-beniget.hash b/package/python-beniget/python-beniget.hash
index 0da4ed7c1b..beb406c87d 100644
--- a/package/python-beniget/python-beniget.hash
+++ b/package/python-beniget/python-beniget.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/beniget/json
-md5  5bebc60d33a1b7daa4b3b27d3d1e50ed  beniget-0.5.0.tar.gz
-sha256  e7af11fa8ec7de3d3eb3d98b1e722d15d44017d8b35d8aa11d54f6719b312f22  beniget-0.5.0.tar.gz
+md5  de1dbd7ec9dfbd5e17c1be1f56130797  beniget-0.5.1.tar.gz
+sha256  976d40c6f22650d133b00291e6fe3ab8e9850a83ba121d834ea5c74db7f66c0d  beniget-0.5.1.tar.gz
 # Locally computed sha256 checksums
 sha256  e0b021e890014fff3f0eca73233f1317ca940ba56f085a644665771361ce4b9f  LICENSE
diff --git a/package/python-beniget/python-beniget.mk b/package/python-beniget/python-beniget.mk
index 33d7c03401..065ed8f5f7 100644
--- a/package/python-beniget/python-beniget.mk
+++ b/package/python-beniget/python-beniget.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BENIGET_VERSION = 0.5.0
+PYTHON_BENIGET_VERSION = 0.5.1
 PYTHON_BENIGET_SOURCE = beniget-$(PYTHON_BENIGET_VERSION).tar.gz
-PYTHON_BENIGET_SITE = https://files.pythonhosted.org/packages/31/a9/cf7c2317da1f5034fdebe84555e14a474b3297ef2d03ad148ff02fef2e3a
+PYTHON_BENIGET_SITE = https://files.pythonhosted.org/packages/ec/d3/14f987e83301a794f8fd3217942cafe3a9ec1440c8dd2882f9255fec642d
 PYTHON_BENIGET_SETUP_TYPE = setuptools
 PYTHON_BENIGET_LICENSE = BSD-3-Clause
 PYTHON_BENIGET_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
