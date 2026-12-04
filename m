Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3493F606A336
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxYAfyRH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 143D886230;
	Fri,  4 Dec 2026 13:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjVeJ3ZbvsAi; Fri,  4 Dec 2026 13:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0378685E90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389453;
	b=fesoLfIAuys83En8qW0YpbGFEfSpMSAa+8s7jByRygOuBIWqWJTaMPcVdypSyQpDrTQw
	 fzLcjULAmDcJ87dTXcsH0roHVw3ApE0TMg5QvqwTTdhSUFTzxP++JyAlDcNCX/pDlnCYg
	 6Aq0z49nTW0cxP7IxzTmuBz2NrdaJSTSzXHyCRki5QApEoR+S9GWXLg8FTOWRzniOvaao
	 XALaHyLvUDudtQ+PIo2QaH8LlnVuX6seSLKrnO7ryR+FFDjkqk4HY9lQaWSBRqhU1e7my
	 jdbENOdba1McpkJ8BW6d0rdnyn2OML91qZs888SxwdFrdj5WqWnjFM6ly0rS+57pPEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389453;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=A78Sxx+Z1s/DMN1YKjdXHgMUfxZ62O5S4eNuDmPpHgM=;
	b=STzQa67eDaJk5vEFb0c9ubfq7g0wUX1HBIL5nGoSqsnyVjXV+JUgSFFV8u6h0msOEXNM
	 OlHJ4AMWSx017N8n5Sx4Gi2FiQn3f/2/xWRxTEDqW+7vwoqjLwFQZQv5ZsEdX61TZTZka
	 2VPoasXe6/tws8gLVmf4I9a5jc8abMNUJYtL8uRuJau6N+2IkgIjKaYBIGfbUitCa0g1y
	 WIB0HzmpK9DsQ9pL1wjR+HAB5pHJmkH6IdrclggTb5BFKa2hqw8A1u9FQW6Xzg9TRUQ1b
	 2x7/0WZow3ZaaKEAJV7rQKU+G/KwwkQR/hwE17kilIBosam8B5680gDABASGx25aYUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389453;
	bh=A78Sxx+Z1s/DMN1YKjdXHgMUfxZ62O5S4eNuDmPpHgM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=PxYAfyRHiCFCkjg8/a1gJmzQmB5nFRj+ON7aIOTe+av7wkt/VCBwqPwcXVCrhBKsM
	 lHOnnA3pBY4Tr54Ol2Qi9mRPq5nFW6IOFq6znL4lI2yXCWpnmWN8v9a93FbkPjKN01
	 nM5al+c1Z68Y7tuRoCQH4ae4wqM2IbIWEMqKcrWo3JLSaUh7dJB9ki2CCAvLDptLez
	 pNXw0gddiuCvONex08iq802qcZB27tRY4P1O4r+M6O+b196CBTNHCnDZUHem8EHiYK
	 ctMs5KW4obZw67Osuq37yI7ZrAgNOBR3mR442BJ2hfwGglbm+JjM/wMlT6y53pIPRS
	 9+s+X4L2uWUjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0378685E90;
	Fri,  4 Dec 2026 13:04:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 434B8120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 21AB6404C9
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LwjeRyWbhfAv for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05CE34047B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05CE34047B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:10 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso8013515e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:04:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389449; x=1796994249;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bnHtelGbFdxhpK5UlrpYzX8cGZF0wXlQBiq5VIoL+xc=;
 b=bzPqi/S6RJnk+IZ11b5yLkxsVDzRZAMDwS6dcI8lkBOu9wG85W+fpDxisY3DukQ/KA
 UM0EMJWZ56RkWYnS7i4YpfGCKwLZlPnVk/dsLay6Q5BLLpmsBWXxU91a+wBCLuBdNra5
 NAB1GgnoNI45w1OtNt5r6XUC2n6LqaLwoSWRjJOSiyB1YjMm+Y3TAgeNGwkvLEyp8+6Z
 Ycem6yFUbwmKdK5ayAzKSjkvmrn5jvgdYb3AHAIYOl/v86ZP92LUDfpAms5cb9LXL8vu
 maNLUKVlqlXOLMqqhkfvQ47fXEZqpk6qe0y6bzY2iLx7H/w/VEdhgQXuXT2qLt9UKKn8
 tPTg==
X-Gm-Message-State: APuU4Z+uiyE9dMX2CeLJrDc7rrF/schhv+/dIIe70OOxrz+q9STgMh+G
 L8UPxGXMClszos+WBSWrAi/reO5q3IkeYSmLn8/69bqoanPg8QoqB2kfnIMA1VJMWkEvbTIhBu9
 3SzraDso=
X-Gm-Gg: AZFdTZdKAlFLxwHYnMhIjhQRv4P6t5VY8nD/yYb2n2oaSO0RL3w2dXw09sWPlV9+iGo
 pGcdtUjXXfwA9Pn4dtM/Z0i/qidhzW/heOUo5+rRYHPRnitdOz+4b8cl3Ufh7o4KTu4E44RnWcC
 FO3EWUWNyj5svianYV0A/1oX78TriuOXfB4DtsG2s3T6gIliLRgsTxkepDuhVRjDilUOBZ4BZJ9
 /MpnoP1YY6yC0cG8z/iQbhlSmy0nx9GCHkJQ4vLUpvTMPhFdoazvzXGrMOsZ7hJ9JQflOFw9Bh/
 jjCeP643HqOfKRGIhw9j/j3Ndf3TpN+80TtqAwljgM/sQHNO7vu0UNURELp2hSsPnCUsLMByKKY
 fyvRqR99J5sWUXuqpXWbD9Docsbp0UBplB2ZKs7fGdUwzzZ8O8sktfUgWWAKfv6ygg8BFGq4+cQ
 dU/aqTrcXKxht7u1xoS33+uF06ZDefu5xzFnufvD6wtZfWjowX/uMLSekxDKA423vbuEYhHd9tc
 oT0aqRRTVI6qsaFAzZaoHpWD1QYXSkQgADnaEN9Ok0gWP/nklHbYRa9wgqC2mbkkKg9xE/dgNzZ
 yDbpGhSoCtpNFQxNepMBEhjplWBUb0Q=
X-Received: by 2002:a05:600c:628b:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bbeb8bd811mr34591165e9.9.1796389449034; 
 Fri, 04 Dec 2026 05:04:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm44159215e9.15.2026.12.04.05.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:04:08 -0800 (PST)
To: buildroot@buildroot.org, Bram Vlerick <bram.vlerick@openpixelsystems.org>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:04:05 +0100
Message-ID: <20261204130406.1526877-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202-firewalld-drop-conflicting-patch-v1-1-e357ef5e1005@openpixelsystems.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2026.08.x] package/firewalld: drop fix
 policy patch
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> The 2026.08.x branch includes v2.4.3 of firewalld, applying
> 0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
> to this version results in the following error:
> 
>   >>> firewalld 2.4.3 Patching
>   Applying 0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch using patch:
>   patching file src/firewall/server/firewalld.py
>   Hunk #1 FAILED at 946.
>   Hunk #2 FAILED at 970.
>   2 out of 2 hunks FAILED -- saving rejects to file src/firewall/server/firewalld.py.rej
> 
> Release v2.4.3 of firewalld already includes commit
> 8cb2dedc0ec7 ("fix(policy): use PK_ACTION_CONFIG for set{ZoneSettings2,PolicySettings}")
> which fixes CVE2026-4948.
> 
> Therefor, this patch can be safely dropped.
> 
> Signed-off-by: Bram Vlerick <bram.vlerick@openpixelsystems.org>

Applied to 2026.08.x. Thanks

> ---
>  ...use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch | 41 ----------------------
>  1 file changed, 41 deletions(-)
> 
> 
> ---
> base-commit: 565415bba5810f1cd73743574de521a7e2e9cf49
> change-id: 20261202-firewalld-drop-conflicting-patch-a814ea7e409a
> 
> Best regards,
> --  
> Bram Vlerick <bram.vlerick@openpixelsystems.org>
> 
> diff --git a/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch b/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
> deleted file mode 100644
> index b875e69903..0000000000
> --- a/package/firewalld/0001-fix-policy-use-PK_ACTION_CONFIG-for-set-ZoneSettings.patch
> +++ /dev/null
> @@ -1,41 +0,0 @@
> -From 511a305c504e4c0928eda670598528309da3436d Mon Sep 17 00:00:00 2001
> -From: Sizhe Zhao <prc.zhao@outlook.com>
> -Date: Tue, 31 Mar 2026 20:46:50 +0800
> -Subject: [PATCH] fix(policy): use PK_ACTION_CONFIG for
> - set{ZoneSettings2,PolicySettings}
> -
> -Reference: https://access.redhat.com/security/cve/cve-2026-4948
> -
> -Upstream: https://github.com/firewalld/firewalld/commit/5fb3914ad830feff6cb2b0670457c60a323c6c6c
> -CVE: CVE-2026-4948
> -[Joachim: backport to 2.0.2]
> -Signed-off-by: Joachim Wiberg <troglobit@gmail.com>
> ----
> - src/firewall/server/firewalld.py | 4 ++--
> - 1 file changed, 2 insertions(+), 2 deletions(-)
> -
> -diff --git a/src/firewall/server/firewalld.py b/src/firewall/server/firewalld.py
> -index be53fbab..ceaa4322 100644
> ---- a/src/firewall/server/firewalld.py
> -+++ b/src/firewall/server/firewalld.py
> -@@ -946,7 +946,7 @@ class FirewallD(DbusServiceObject):
> -         log.debug1("getZoneSettings2(%s)", zone)
> -         return self.fw.zone.get_config_with_settings_dict(zone)
> - 
> --    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG_INFO)
> -+    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG)
> -     @dbus_service_method(config.dbus.DBUS_INTERFACE_ZONE, in_signature='sa{sv}')
> -     @dbus_handle_exceptions
> -     def setZoneSettings2(self, zone, settings, sender=None):
> -@@ -970,7 +970,7 @@ class FirewallD(DbusServiceObject):
> -         log.debug1("policy.getPolicySettings(%s)", policy)
> -         return self.fw.policy.get_config_with_settings_dict(policy)
> - 
> --    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG_INFO)
> -+    @dbus_polkit_require_auth(config.dbus.PK_ACTION_CONFIG)
> -     @dbus_service_method(config.dbus.DBUS_INTERFACE_POLICY, in_signature='sa{sv}')
> -     @dbus_handle_exceptions
> -     def setPolicySettings(self, policy, settings, sender=None):
> --- 
> -2.43.0
> -
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
