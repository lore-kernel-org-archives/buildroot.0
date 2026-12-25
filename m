Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995CA606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ipBHY0zC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YgHC2UdN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FA4740B07;
	Fri, 25 Dec 2026 15:36:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wD0z9lme_xZ4; Fri, 25 Dec 2026 15:36:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6E655404F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213016;
	b=VKHXArYkOwn0H7X/i7QjST9BlPR9PVRO66tq7xwhkkwlwBeoHOzb6CePPohs53jMfC3+
	 Sueifh5y8KgIWVbdXwuk+NrqR9H5hlR0T8cle066zgs/FaHt+Oclp/cWoRrW3UIDY+weF
	 F+ojd/xdF1jmLB7D79NvZT9UStdi0BM5GRxZGiDow7PZIYDpFTL58njgGwofcwBCCyJWm
	 oVvJoNqcqkMUgdbC1mhAF7jI0x4l75oojAh/UBnAfHbEtx3lufdNHFh8xkr8aJljt4MrE
	 aOzjd/WlSSlQeZhGpMzgmBZ1nCbEB0/QNZDObIqhrruJovhJ4OwZDnKTGr0DJdH7ubA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213016;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GLf7AnKI4JNhemyePh5Su6W0qi2nqrA9+s9mK6htAcc=;
	b=scMxBEB7NuMWeBQw/RH4zr51vKuB7jDPrYY1aQZQCrazUGCqxc/s3Ud7+PI8icYtY0BF
	 NzSDEUwus9RB2zhggpr4+z39wjzwVGIH67zzHqHcBBwKHwhugu9Fw2ARf4swbHUxxenuA
	 jdnHS8VTurXvpYoqABxefleahCohUFZgK+xc45a5SXsC6GMVKJCyuzQvQd1XKE7UNAwUC
	 //paS8mUZeJDK/YXvW1cQuoi009BzmlgpPEdBy0tjjZKl+aUSTqph9tt/pjCSEY01UW6B
	 M0tpuAWS5nB4drQ71LrEsCklwT3GSV8QsWm7WCIMSUCMYcGMW6vR31ch9OXxk+M+RPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213016;
	bh=GLf7AnKI4JNhemyePh5Su6W0qi2nqrA9+s9mK6htAcc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ipBHY0zCTjircoYwrzwgd9MlP4u0Sh6UTMGCQN3hZGEWfQXYYWOaAICIUoNS1UA2P
	 02qcNqycwEO6wm9tEe+Uhoyrhdr/aM2j1ElZLj8xBifcIjaHUO+2BbbV1v23dyaUeE
	 JdXWfE5vmsFJ9ZkATIJpzguMJSjYjFXzij50zbInNloPZVrQawGkUOMS2ZJHdnH4v2
	 Yb4zV9Av+KsLynwZr0f+lpdazW/mPQNUR3wRir2GgXmbs6OUlW6Ph3QMSm+MqgFhYl
	 gJZVpCiG2NHta7WE4VmUGEkWSo0G2dMfZZ6trq/dRx3Rx1bBAbHxSacPCYU+VdWUzq
	 32/wZxzgSYDjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E655404F9;
	Fri, 25 Dec 2026 15:36:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1AAEB6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 18409400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fCDc_TdvnOGH for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 01813400E0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YgHC2UdN
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 01813400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LYxrM4iLOpzh7LZxr5zU; Fri, 25 Dec 2026 16:36:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798213005; bh=J3+2KfkYlDSkk9riepWXrfVf7/lFJlIiDC3Lb1NiV/o=;
 h=From:To:Subject:Date:MIME-Version;
 b=YgHC2UdNJ1idLTNTaYYcZSVqMYbcWqht1ElDCxs97RTSbsqmX0lYG18XzxE6x0++t
 42w6zjqijJO6zXweZNYfpHkr4Lx562e2buJ5LovWdSTB1xpu72Sm81VkMmII48ALHn
 cjDFWw8VimlQDTuqAXJNlcyeUmKjVgAVDaMs1/IPlcXZJnCYixEXbylOXGKBLZzERN
 GOEp3S6+oji3EeasU+pqNksYaOLWDo3rRudn8EMymGJQvSqs0bMbhIlq1oXsg0vPXe
 jSNfH/zMoMEl5ilVLlyUI02FWdZeuJZ5rxEvbW4Cdfz1m/8KGo2Icvt3hr0HLD8Gb9
 4E+FPNRtECL+A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Fri, 25 Dec 2026 16:36:04 +0100
Message-ID: <20261225153608.1475408-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD4FXmXUIkSvTb6kj+TQrRGHOl5Fz9kyw3nZrRotFDCashP0sHfLwzQSFYqN8gGhTm5ha3E0isDrQM75CZJ5GzgqLaS+CG2G89KE4+dwydtojuw8t50a
 2cADcnt7OABXQAUemSzsIsyVA2q6eTiPk1+TKizygHfgQw0VZJsQPgguSx38qgiqJbmyCzjwYgMbaJ9R6HcyJaU2HQeFLg/NXnQNllCDuFyrUrRy/7IYzkPa
 hBDX6I+O3+4prJ2a+53E/mxXEFT6gV2MexABnUJ9lng=
Subject: [Buildroot] [PATCH 10/10] package/mpg123: disable the audio buffer
 without an MMU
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The configure check for fork() only controls network support. On RISC-V
without an MMU, mpg123 still enables the audio buffer, which calls
fork() in src/libout123/buffer.c.

Pass --disable-buffer on targets without an MMU.

Fixes:
https://autobuild.buildroot.org/results/e1442e0f38815e5f011dd28b17218404f52f06d2

Fixes: fca0899dd6cb ("package/mpg123: remove MMU dependency")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/mpg123/mpg123.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/mpg123/mpg123.mk b/package/mpg123/mpg123.mk
index e6c90ce685..bb7d4e99e3 100644
--- a/package/mpg123/mpg123.mk
+++ b/package/mpg123/mpg123.mk
@@ -81,6 +81,12 @@ endif
 
 MPG123_CONF_OPTS += --with-audio=$(subst $(space),$(comma),$(MPG123_AUDIO))
 
+# The audio buffer runs in a separate process. The configure check
+# for fork() only gates network support.
+ifeq ($(BR2_USE_MMU),)
+MPG123_CONF_OPTS += --disable-buffer
+endif
+
 # output modules are loaded with dlopen()
 ifeq ($(BR2_STATIC_LIBS),y)
 MPG123_CONF_OPTS += --disable-modules
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
