Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F12606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZTM60Nyk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QBZdgmA2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70F306064A;
	Sat,  5 Dec 2026 18:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9yUw2ixK5ET; Sat,  5 Dec 2026 18:03:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 68DE06064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493788;
	b=MIwRDhy0sdaQzW4T1V8KU9jwoDz97+dzyRMv/6+3/xoUxZZr8zwqs4tbjFwrEB6WhPAQ
	 Pu1G3LEy3sIDBXkS+7LfG8FrWG1FjFBHlVShJ1q3cTZ0o1YOMVOskszFqHCcKSDQAhAzx
	 zPMy1HsUadGLju479Qw6o19w7IarVLFj+UboI3OpWn/S+b1IUsD3d1hOyIskrlQmL1qHQ
	 v1em2pTs1cE2tXhXPXgvbFCMym4WsLJqbWfUUAr++T0duIUvk8hImb6i1+WI+CjuJbU9m
	 ZBd/U7Nulq723nUzssAVyDTADDtR8N9jViqzhYRydq9O+gyFUzC5/aGjSJ1Mlq9bb3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=R64PpAoc5fnlNXQjrx63a1mEcHcilxnQXobwWcpQMQg=;
	b=iPy6NptQ9pPSnrtWCHlETqr0rqvKvdqY8LFXNuFxQep18b4JZYMvgqDJYr4RKNCbIDMP
	 NoV2eI/oAwFqf+xhkxQaet2DP2gTKPjLg7AKcFzjjOINtDvybU5hLrc9yepdFvH90uFh6
	 uVlQyOZQdB2dqvA4MAoaTx82sWZWEnexKlyxVsRTVCgQ1qzR7jzI3Oz6Qf1GgPjxatVJ7
	 QaZg0yy0zxeFMEKgcagyLwgUAokdWKHkvP3thuc5R09YPvJ0sdE3l+pRYhZNk8T4orhuP
	 V2vmn4xPXiMJ7EwEUErAYd6m8/H/N0M0V3eSDK79/neVs9P+T4UUxCCz4dGckLK9+0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QBZdgmA2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493788;
	bh=R64PpAoc5fnlNXQjrx63a1mEcHcilxnQXobwWcpQMQg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZTM60NykA9Pj+4x94UoyKrB0prYqHm2TL2MZilywGBeIejSihXDyS9Bc0IFARjwtQ
	 9me+bST74U+VNYNIDm1ioyjst+wjXxnkUfHYGejq1T6HTbEIXq98VSeEy484odeCWD
	 NO05W9pQQIxA79PZSsoa2+frOstRjawT/mdwN3m3vKYRvXXtTDn064yTMDDt8NBZ71
	 1oG8IMyzmCENXQzkOfvgv0SeAlmmhw1V/5fMIz8oxdhGnsAvoNJodZhUwJ818LtSFj
	 qTupcS8En+9oiW8urZiUGOp/6TUUTgXNHvZoZIIJZ2xxrquKSgmJ1PTSNJq23XoNOj
	 oXgs3RZQDLVVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68DE06064E;
	Sat,  5 Dec 2026 18:03:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 428082C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3420D6064A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vq--rG13TDIk for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ECF9B6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QBZdgmA2
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECF9B6064E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5zxnSOa; Sat, 05 Dec 2026 19:02:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493771; bh=tNIORsfxk2SCvszP3viBiY3uy8l1Qb2aiUX/qxU7VSs=;
 h=From:To:Subject:Date:MIME-Version;
 b=QBZdgmA2hQ+Qr8c862S16kn2jSc/EX5jQ/cMGJ2+/mZ4UkhwXy9f0UWLzuoHh0mhO
 o7ombFKA14A9OnbUiQwKkzTzaDArIx6wjYsQHtvI8leilFiIEAntyQ4Lb/su155h3/
 mX3NnYZRkBpaxQas82RX2txWjAANlxZ4j3OTJ5xm3vMvkgriS2LbE85LeORICpHyPA
 rNGDAzI3PpHk7YcN1/IOBaRjxKr7PtPd8XcPyRleZReA+4YSsETOQx8rDVIfEl2npY
 JNe1vxq8yd0kqDryrqxK6E+pzcLeWUpY/uvLf//Sux8yFS/3GmFcm7+NHI91n08kuJ
 FLX0US/H6JVJg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Sat,  5 Dec 2026 19:02:44 +0100
Message-ID: <20261205180247.13158-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJaPyr+ygwnW9pDvEM0zitZSZSrtNSlSM0BBqCxfsYOE8FOnsj2qS9Yx1C6wpMTjRAY9FWF6OevEnDyLhUMciWrH8mDdhXRQanJMr8/lekez1sGgMdGY
 UrTnWWn8GnaYrOGJ9bOIFz1zXIuNWgkRjxE0txt1ezIi7dSvIzDlKbGAxdJ9ovOpUN45DqEqqpoNqPK4IxdrS5/qPYGbmUXHgdKb3QAwHbc82NhVgz1GKAS+
 9SgrOICW/Zzbh5r4LCMGQd7ddA7BU29OqD6ey3aelsyMg8yvGKAWM2OL6CdW6RSueSXFFlUA+f8ceujJco0B8A==
Subject: [Buildroot] [PATCH 9/9] package/igd2-for-linux: fix build with
 64-bit time_t on 32-bit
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

expirationTime is declared as a long int and its address is passed to
ctime(), which fails with GCC >= 14 on 32-bit architectures with a
64-bit time_t:

src/gatedevice.c:2640:265: error: passing argument 1 of 'ctime' from incompatible pointer type [-Wincompatible-pointer-types]

Add a local patch declaring expirationTime as a time_t, which also
avoids truncating the timestamp, to fix the build failure.

Fixes:
https://autobuild.buildroot.org/results/6a9/6a99fc124d410f01c7f8b40ca53b15820ecf9a61/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...mlist.h-make-expirationTime-a-time_t.patch | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 package/igd2-for-linux/0001-pmlist.h-make-expirationTime-a-time_t.patch

diff --git a/package/igd2-for-linux/0001-pmlist.h-make-expirationTime-a-time_t.patch b/package/igd2-for-linux/0001-pmlist.h-make-expirationTime-a-time_t.patch
new file mode 100644
index 0000000000..0464397c68
--- /dev/null
+++ b/package/igd2-for-linux/0001-pmlist.h-make-expirationTime-a-time_t.patch
@@ -0,0 +1,76 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sat, 5 Dec 2026 16:14:23 +0100
+Subject: [PATCH] pmlist.h: make expirationTime a time_t
+
+expirationTime is a long int, which is not the same type as time_t on
+32-bit architectures with a 64-bit time_t (e.g. with musl), so passing
+its address to ctime() fails to build with GCC >= 14:
+
+src/gatedevice.c:2640:265: error: passing argument 1 of 'ctime' from incompatible pointer type [-Wincompatible-pointer-types]
+
+On those architectures a long int is also too small to hold the
+timestamp, so it gets truncated when the expiration time is computed.
+
+Declare expirationTime as a time_t, and cast the remaining lease
+duration to long int where it is printed with %li.
+
+Upstream: https://github.com/Orange-OpenSource/igd2-for-linux/pull/2
+Assisted-By: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ linuxigd2/src/gatedevice.c | 6 +++---
+ linuxigd2/src/pmlist.h     | 3 ++-
+ 2 files changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/linuxigd2/src/gatedevice.c b/linuxigd2/src/gatedevice.c
+index e0aaf48..d663cfd 100644
+--- a/linuxigd2/src/gatedevice.c
++++ b/linuxigd2/src/gatedevice.c
+@@ -1494,7 +1494,7 @@ int GetGenericPortMappingEntry(UpnpActionRequest *ca_event)
+                 temp->m_InternalClient,
+                 temp->m_PortMappingEnabled,
+                 temp->m_PortMappingDescription,
+-                (temp->m_IsStatic == 1)?0:(temp->expirationTime-time(NULL)));
++                (temp->m_IsStatic == 1)?0:(long int)(temp->expirationTime-time(NULL)));
+             action_succeeded = 1;
+         }
+         else if (!temp) // nothing in that index
+@@ -1593,7 +1593,7 @@ int GetSpecificPortMappingEntry(UpnpActionRequest *ca_event)
+                 temp->m_InternalClient,
+                 temp->m_PortMappingEnabled,
+                 temp->m_PortMappingDescription,
+-                (temp->m_IsStatic == 1)?0:(temp->expirationTime-time(NULL)));
++                (temp->m_IsStatic == 1)?0:(long int)(temp->expirationTime-time(NULL)));
+             action_succeeded = 1;
+         }
+         else if (!temp)
+@@ -2007,7 +2007,7 @@ int GetListOfPortmappings(UpnpActionRequest *ca_event)
+                 chars_wrote = snprintf(&result_str[result_place], RESULT_LEN_LONG-result_place, xml_portmapEntry,
+                                        pm->m_RemoteHost, pm->m_ExternalPort, pm->m_PortMappingProtocol,
+                                        pm->m_InternalPort, pm->m_InternalClient, pm->m_PortMappingEnabled,
+-                                       pm->m_PortMappingDescription, (pm->m_IsStatic == 1)?0:(pm->expirationTime-time(NULL)));
++                                       pm->m_PortMappingDescription, (pm->m_IsStatic == 1)?0:(long int)(pm->expirationTime-time(NULL)));
+ 
+                 // if buffer runs out of space, return error
+                 if (chars_wrote > RESULT_LEN_LONG-result_place)
+diff --git a/linuxigd2/src/pmlist.h b/linuxigd2/src/pmlist.h
+index 017500d..e79763f 100644
+--- a/linuxigd2/src/pmlist.h
++++ b/linuxigd2/src/pmlist.h
+@@ -28,6 +28,7 @@
+ #ifndef _PMLIST_H_
+ #define _PMLIST_H_
+ #include <arpa/inet.h>
++#include <time.h>
+ 
+ #define DEST_LEN 100
+ 
+@@ -53,7 +54,7 @@ struct portMap
+     char m_PortMappingDescription[50];
+ 
+     int expirationEventId;
+-    long int expirationTime;
++    time_t expirationTime;
+ 
+     struct portMap* next;
+     struct portMap* prev;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
