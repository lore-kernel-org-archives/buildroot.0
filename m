Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02CA606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tcoh28GP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bS0HT6lC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A438180C0D;
	Mon,  7 Dec 2026 08:03:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WwjLQL2_nziX; Mon,  7 Dec 2026 08:03:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D94E380C53
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630608;
	b=EQxKb+RztMTTGFTU0cvITx4FUA8p73fqoxAnl7CAlYYhYsI1KetfO2n5al/i7iPkYpoo
	 fanHWq1oH/BXx4YnWMS8IvAWheyruNKEYhQjbumxblfoK9Yjm6/3YRmuIXitP/h2FQoq8
	 BZEDMY+aSa62CY/jn1lD5zqNO7B7Z8ghFgSflMf24KHvt1288NYuNsrDERI8Yw2YVWewU
	 +Unaf66mZZy/pvhh6huirQG/Y3QKJ1IjOw/aXOBKcLTepfpu0B1YH8w/jjyV17wxED91v
	 0G1nOMiXnYbSSQji+GHwVgPA95weMsGUJrEnrCnNAp2zo8oIB4QiZ2Xq7IL3kzp8gtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2mtQr8w5jHyRH+sSrV0rUGIcmqtUlCXbaqFpvwTZ3Sc=;
	b=ZyJ6CT1G7dDNTZM/qWSdZHMa265DiMkQfGIoaAOdRxATnj49mc0MN0QkCv00VmLdWZxk
	 RqdGB0SJPDt9qQRSlOom7Z/ct3OAxtlkDE61cdupMas2fV6UOV/scHy1VLaYAjRthVE8i
	 gvHO8h8LGJho2fyTmlagzo7ISdWHDh8f8FOksBOJr1nBFhhIUmPo/G3h7o+uewHtoTCW1
	 dhfCM6tOVcuf13qox+3W+z9/Qs65wiXk/W51AhZsdycK24t/2iHP21Y5wH4Rm0si53nEZ
	 aeYb0M6cR1qZtlvyL6Dwy6DsxbDcPcBYSIwBbWv/8VOInggwXmW60CeMikap7btWlJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bS0HT6lC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630607;
	bh=2mtQr8w5jHyRH+sSrV0rUGIcmqtUlCXbaqFpvwTZ3Sc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Tcoh28GPPZvwRQwkAteFnMjv0+x+YBmGs5/bSwtdaO1rmifMjn2auGXMFZA1uTX3v
	 scL4REeGcumj9U2yh10KzDrK8z8ME5AywpIJhUawiTzn0MQeZUtlgdVeEWltp/L07M
	 hcVIAZcW7Khv1lGQfwY/Lk5BxZaHJl9KxE2dAWc4nv5n1JtGanE8vhnpxWwFid/7cd
	 Wo03rqYQPRfhTFpdGvJD3fpzeJDTwta34j0M6PYkPbc0fjODXUYc3uLqimrmhNgJOb
	 K3WDpqNrBGEmp7WEzk+ED6t4D86vrZBj8ZLYvUK7FjhaSNMVuVESXj5ZjzYn9fjfVd
	 JGpWv38HuDfSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D94E380C53;
	Mon,  7 Dec 2026 08:03:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 044E125C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E708A80BDD
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2JHSizvtypD3 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B289B80BCC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bS0HT6lC
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B289B80BCC
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:03:24 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so30576875e9.3
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630602; x=1797235402; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TcHRneY8yc8PDvDU26wMoGEDlrO7eGv4R93iZ8Lnk+w=;
 b=bS0HT6lCsAQQ9fQa+ItryXQu/rk445heNXBQurAq31/1zt+JoHEnx+kbml6vObgP/q
 NxHVRxdZxCGNGDh/0FNAGdas1+rjtkQj29istf/AZFiW2jDolU5iriSWgmCC0T40d/XR
 3ITBBjQLTlXlZVcXhPzwYuDJjk7OcdsNpfS5ulZOj/YsZNT1zL8CrkSb8lPyy5ohjo+M
 yQu9LHVMrbhitEDjI+Vwpngii6EmYB1quWj/psUPdONhG5E5LEfMxptC+lh6tGjFAhia
 OvS7uPmYcPAgM2MktnWUoGzBCP3DPhIfNv3NdfotwXksA2osgdMIcSXH10sPBdPv/9Bo
 0EIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630602; x=1797235402;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TcHRneY8yc8PDvDU26wMoGEDlrO7eGv4R93iZ8Lnk+w=;
 b=hi4m7CMnrnOD6VhyJcdXY07zTtu2In0GRYyFjBhSRk+c+//1Wrvbxt4LdafsvrZtFs
 +So9bbsCc9PH154sSpIwdi8xMrGOvCBZKfyJ1zUzU4/hkXY0oWCjDpt3bYfHegNHibIa
 SmRyUOZXaNhjsl2Swbin7CpIWsRIzNHromTLxu66plBAZLoUxKh5974DgP8Z3AbmOd2x
 SEltwoUcKmAqWo+rJg7O6ElZJnXvhM5y5B/cpVTTaSHCRSKPdk9R408ekFHBKhhQITHy
 SB/ec4w0XyeVjgRS1KRKVw2fcsf6j3yMgSFy/xvmR1W90nCtYlP+Yy5uQY4UFnTIINxz
 1g0A==
X-Gm-Message-State: APuU4Z+PTvEs3G4/Y7q16XyenHBhqFRo32xx/NUPQhLJPpy1p/mciLir
 P179cCEygWqLysCsmjVq6WwGxommauvBWCOKSiPZYuEvq9C0qKz2QDHTsbhxTw==
X-Gm-Gg: AZFdTZfB87fMlqtvo2oEHLz5iQoQIScNxbpE4+3F0bVph+end3BmKXOKsRY/9V0vOlR
 idzCwIXGH0G46aLtqUXE8oQhhvCPeK+pW6UgMNqJXKHE30OHULX2xDLebFvfvR0hpgFYdDyFAGo
 75c0uzejps7azkus7jhr/z9u+Sqh/7ohFbpccU7bjR7uFXrmfwOq18AUw7NPU2zyfiIAo82QyJN
 l/kCXB6xJd2TWL00xknK+QbmzE2sCZWVfz1JwsQSNzxjsYjacHR5dhPwT1BDH4JijHBam9zK156
 /LeIOB5JFpH5Nv+HdBGXDWZcXKeBlPuWJ7HW/VUEQIlyItgQ8/6oR4W60aASYavzipOB2Oi4QxO
 ndUiWp+SBtbqpfEIiOpAhYM4lkYW7pkDv0M9NjcmZHpZ/+G2AisXH4uYrIoHlGZikMB+lzGZMXO
 lBaDpItgAAZmodckS706/Ii3VM01ygf82EnxZQlv69mUKeC/TJpFffzSJeiSD/OV/0M/Ouk3lzu
 ddDtxDBp58LBV6IupidIBfHgIrho2n5gOTm6+8iuatXX+OB6iomEPDWrjeRoYtR5E3UcKn1N4JR
 w21jF5yfqyJrv2euetb0Ug0xinHBlfQomwDuBr9/L7FDQFUxfaGFCLNNWIGaSOUeVfXxk9v4dkL
 pTVAF3EBMJa+/+fCbZ4nj5Ea8PcNGqQ==
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id
 5b1f17b1804b1-4bbeb6eefb8mr211307305e9.3.1796630602330; 
 Mon, 07 Dec 2026 00:03:22 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm516131775e9.1.2026.12.07.00.03.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:03:21 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:03:19 +0100
Message-ID: <20261207080319.272934-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/janet: bump to version 1.43.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

see https://github.com/janet-lang/janet/blob/v1.43.1/CHANGELOG.md

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/janet/janet.hash | 2 +-
 package/janet/janet.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/janet/janet.hash b/package/janet/janet.hash
index cde34582b..bd0060472 100644
--- a/package/janet/janet.hash
+++ b/package/janet/janet.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  2391f8c6565742dad1c5e8872ad1d570b64a239d5d1ef11a188fc6b400457a04  janet-1.42.1.tar.gz
+sha256  01e82762eac894af315db2e1e0cecdf3a935a27e2cde79ec1b8840a8a5ae0e85  janet-1.43.1.tar.gz
 
 # Locally calculated
 sha256  16e31703a3ab5c4d3e35aa8bd607551911a9d981fbf0b5fbd832fe6eed4b70ca  LICENSE
diff --git a/package/janet/janet.mk b/package/janet/janet.mk
index bd274f28f..36f9e60fc 100644
--- a/package/janet/janet.mk
+++ b/package/janet/janet.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-JANET_VERSION = 1.42.1
+JANET_VERSION = 1.43.1
 JANET_SITE = $(call github,janet-lang,janet,v$(JANET_VERSION))
 JANET_LICENSE = MIT
 JANET_LICENSE_FILES = LICENSE
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
