Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Mb/ZyLU/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CEF26064E;
	Thu, 10 Dec 2026 21:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bqILUIK_-Gu3; Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6525060AA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938986;
	b=Niuk+rfiRYGLyQrt3ey7U6kQ0uKFl8LIceVbthPECMrEznv1+uaH+WWYcNSpUDu/k01i
	 Oq0gx3llqgV9yDgDTb98A72P1Xq2pElB7Un4IFwWyDrD2z6+KBLDqx3VleOOsGvKof4PI
	 dxtxOhzc9eLIn+r7BQicce3jkxRQLWdvvpL+rv/2mZJ86zuOffKvGHi06IUxgCDIr6r9R
	 t/7bDUpcLfoxBeaR/eB2LbK5FRrc/EJeNnSWMC8PaAhAT2LxXawPRBiDdO/+ajCN/WH/y
	 TQ7g9WEr8PuGVExqq37XMY7aaQ8yfVF9rP73V7vZggHprjhVOXauxio6iklzk9CJI3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=bIJwqHHzSXFgElqVd/GfPbpIrr9OhrLF1urkJhmCZgw=;
	b=fO6gn3GRVgHDTzkSEpu+6c+JWcTVK69OjMQzy9QN0ie9uZm+HYjCs87uvcM1oo1r17+Y
	 O+Jtcv7xldkd0IXPiPOhlxjb22n19xMPFyPzdUdHmtMwbKal50H+tcxxHqmYaKbWGDNzP
	 tyt26WJZ9GzBmRYfNTru70xWYMRz0htTch9vv4A1gW6SzM5Nerm2go6MfftBYqSsrFbfV
	 xVgxFjGUjB+BZonITW9zund67H7RIUI8gXAFo5X6F8teiayyPxALyvHa88iIlgrcxV+WF
	 asiCi34pRPVef47ZAgOr1Gu11a/h2CI5sOtCO5VPdt89e3+kxe7ypW/gSBiPi/f+R4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938986;
	bh=bIJwqHHzSXFgElqVd/GfPbpIrr9OhrLF1urkJhmCZgw=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Mb/ZyLU/dBQ5Bk/2GzbBpgJlVcqHwR8VZB3zRZR9je9vbTupHTErraMPcNOkhpZB6
	 bI9suzhlVfRbPdLVIa97U1xM4ZpERfck0ZCuCGe8daT5jpPuWDjoVGob27Jay45PsM
	 Fgoju8n/VcS05hJfMNeOGEKxfDwjODng3FBAtNIxCZbuHAyIP7dADeM8CGgd5oCDcs
	 UKaRgT0PBLGqudrp8+2aMXYPb/GpEUUiMf/feLf5BMRwA0kaJimBYwLfZ0CqwrVa9C
	 oVnthgTNWte8xp9cly9xAHYk+w6OZSoizwNslUc4GFNjOwcs7kd5wAs+30J1y7FZdh
	 xOR+cgekkICxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6525060AA4;
	Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A81C22FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8EF9E6064E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h8_DZuJ7xzEC for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B3E4605E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B3E4605E6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938980; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:MbaHYx+bEWfV6dlUutdhDEYhBDUc
 EKMAWkLYWBxI1kWlfCGIrLSLu8tlqEWiP8kI390InrVMgt1Zhdy7NJWxByMX8eMFzAb7he97XUh
 CvlhzOloe0I8N0Bs+DF+kkUHRkhePUx2Lbd/mtdU0eB22zgZ1rZ/9RuqOnDNQTCkKHWyt2cyBW8
 08jqJB/fMHsgGh+MxLSY4cbQqAzvF1FwY4hmwAfv0vl/gDu75eCqY1abY8y+duWceTWANSWWVtT
 Y+W4ZC2dnO448Qo4apgbjggo9G2EGcWDRPISrIZFGGCURwzuCY4+24N7tAtqZTal+eW9zwYZE5j
 XqXaaLkvt1wQmQ==;
Message-Instance: m=1; h=sha256: exnvEQY0M9ZUR0IH1LjTtFzr0XG9cK4aWSEuZ/4Zm+Y=:
 Jb9sc3vk6rMVM/sQNwY4+LEaT36G0HESU0nuhHJWY2I=, sha512:
 C4YkaBqJvbmyXnDKxKYnSN2ZddeH+fS8JdLZGTRuFcba0xBBNDUhKDUowJ8cRVCNZ4CTHwPc4clFkQd9DlueQQ==:
 gbMvcyAk6BqT1n9CEoL6F3468VD40z8vEmCw54DVMCvpie6qHCy5aEzUFbV1QX8ziz37OhDa76WpiEo66X/Oug==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOzT4-1xnuSD21cq-00VBQR; Thu, 10
 Dec 2026 22:42:57 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:45 +0100
Message-ID: <20261210214249.2200055-3-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:nAbT4O00Sfpk8rdgcmnEB/gMIQgfENabYvdnXd8aUXlLRZct2P2
 E9s7Df115jRPMaFlsL0/X097PKOt6B9R7jbc6SWu0cAw7kDcpEPllw4XEMQHZTKPN6X6Q9u
 X74AAj+f/KcmVFWgRri7lPfo3ewRFC513SX4YDm6+fHKhYFv1Vs0tpJfJi+YhGVGSFwVz2d
 hERZGbNQqlsZAnQWlvaAw==
UI-OutboundReport: notjunk:1;M01:P0:cYpCyyS0sCI=;oUtCIkgy1X9R5agtm/mO67ax8o0
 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
 lm58GDMnwWrhDNxiUl6phH+6Ju1BtbCjuFyRg==
Subject: [Buildroot] [PATCH v1 3/7] package/gpsd: drop optional dbus-glib
 dependency (use simple dbus instead)
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- drop optional dbus-glib dependency (only used by non compiled
  contrib/gpsd-dbus.c file - see compile instructions inside)

- the optional dbus_export option only checks/uses the simple dbus-1
  package, see SConscript:

  1242     if config.env['dbus_export'] and config.CheckPKG('dbus-1'):
  1243         confdefs.append("#define HAVE_DBUS 1\n")
  1244         dbusflags = pkg_config("dbus-1")
  1245         config.env.MergeFlags(dbusflags)

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/gpsd/Config.in | 2 +-
 package/gpsd/gpsd.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/gpsd/Config.in b/package/gpsd/Config.in
index 0848f8181a..fd345d9111 100644
--- a/package/gpsd/Config.in
+++ b/package/gpsd/Config.in
@@ -18,7 +18,7 @@ menuconfig BR2_PACKAGE_GPSD
 	  the sensors available to be queried on TCP port 2947 of the
 	  host computer.
 
-	  The D-Bus interface is included if dbus-glib is enabled.
+	  The D-Bus interface is included if package dbus is enabled.
 
 	  https://gpsd.gitlab.io/gpsd
 
diff --git a/package/gpsd/gpsd.mk b/package/gpsd/gpsd.mk
index b23bc4c065..d597c722bb 100644
--- a/package/gpsd/gpsd.mk
+++ b/package/gpsd/gpsd.mk
@@ -74,9 +74,9 @@ ifeq ($(BR2_PACKAGE_PPS_TOOLS),y)
 GPSD_DEPENDENCIES += pps-tools
 endif
 
-ifeq ($(BR2_PACKAGE_DBUS_GLIB),y)
+ifeq ($(BR2_PACKAGE_DBUS),y)
 GPSD_SCONS_OPTS += dbus_export=yes
-GPSD_DEPENDENCIES += dbus-glib
+GPSD_DEPENDENCIES += dbus
 endif
 
 # Protocol support
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
