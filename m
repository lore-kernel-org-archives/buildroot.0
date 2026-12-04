Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB120606A32D
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QixJ++gr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC6E061B69;
	Fri,  4 Dec 2026 13:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id id626ylhI20c; Fri,  4 Dec 2026 13:02:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BA41F61BBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389337;
	b=CElFDzI4Alq4yEc69gymlrLziZXJEEB5w5SHWOzxLlwJd8MJlRx5tFK+IBa9UUsLVNN4
	 pl0pwGR8nBByP9wZkGs6IPzzxm/DGSpzuNuu2eZnctUEtL2sWqI05iU2NGE+rJaDyQ2P+
	 o0rKdTKd8kShBP8BLCg1OAB5+7vJETDEbs+evVA8DwYsspqFZ3HFRNa9ZbLSWar8c2kUW
	 0lUyrP/H8s4Fe5X1RTf3kULyzanB71hE2+6ik3P+TOevnfghZQpb+mtn4y2YnPrWO4Xa9
	 EoFqBzkrL2H/sddYP+980Kqb2HXiMCrYpSgmaBa0PqSspeP4KbtEgsEw8WBoPpsdI2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=q3sF3mnQRiaiQ9N5WeIaUT3zcs72YSG4ZXjkrqjSaSM=;
	b=rakFmlpGSxe9UehxqSlzTpxXlJlwQfxGsGdttn9L4vVPA7TAYFiwRzL/rhZxfHKVCPgp
	 wKs/iiP0G+0vjeJuDHrnXc3a7yzpUlpnzfjJpBOsC9rBe1tyfAQPkzRa+amJIGLffaqvA
	 caeIvs9gGa8GEwRcAYgZmupea0yZoY736GINYqNKePwHZC5LaShCDluxsTZpbe/Uv0XJw
	 VgWU4sVT6RRID+pH4AdlAOMTK2LVFrubznBesalQKmXbRda4EQK8PCJqd4SSWC1NpV9D1
	 JjiWrNV3ltqFMXM0UrzUyhLolM8HNDJu7ZjtMUPDBkSOl4t8uxE9DSdlRiwxFEmAPpw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389337;
	bh=q3sF3mnQRiaiQ9N5WeIaUT3zcs72YSG4ZXjkrqjSaSM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QixJ++grz1cRIYu4B5jpXJ0HufmJUxfCDqfNXOTtbu0JzhgAy0emwzg+pH/Md41Tg
	 zy385XhnXft9UTba5QOmZZYyND9Myw9sUAF6/uTNIdj5IUyr1QadkySsJxQEYYXnqv
	 a/pmbVehKzZm2KVrXsbbxbp0mGutmudnzfHme4LVQYrftEtAGhpZCYb81ZI/BLFqJ5
	 jCKwp8NsAolXcmmC3JUQk0ybJKrBN9gTCDjopnyZwsRdtaWLanMkexHz8GM53m13FV
	 jPrcLTEV4OY+6oGNFnn19Q66wZqDvbdI/h6mRte6C07r6mxfEPmj2FOvXSS4N1tlTH
	 iaTAj10foE7dA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA41F61BBC;
	Fri,  4 Dec 2026 13:02:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 24FDCE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1788F61BBC
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dCJlzznW1_9h for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0AE8E61B69
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0AE8E61B69
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:14 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so7421015e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389332; x=1796994132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LSUqyqu9agVNkidKgKUWv/oAHs45VpXWIYZ6eVijZIk=;
 b=SLzHQyqcqGwitthbl97p3s6tOLQoRl49cu5St0RgZ6L1thu/dcPaxzpqJvMofO51Fo
 x/H5KnaHACT/7lbm0JvxdKJudVmoCc0tVg6uf7bpqKkw0v9EcXu9LJj/sCK7oFpT0B7c
 0RLAUH0FBmQAgM47vwDv6ButY1iYfuaQeSImLq8Wh+a+hURKCZLRcmDwcPrxIGcASDJo
 VoDvAO1TWAquFaUkGNK/W/oA+RUnN+EtqV+7P8UqzamUAqk5PZjV4WqHusjsrcAlLc6k
 MTWFoVqdSXuxorg+bCS+QbDKcHhFbi1z7akR5BtDAgDxDUzWbDEZqJzkFWWas+w4LnXU
 SDSQ==
X-Gm-Message-State: APuU4Z8djhKZQKE1X3trzYvq+6zpoNHMCP1di8Mp7lDeFmdaIhCoNKV3
 SOxk+ANNe2NYz8AAY+q/SPoBoqLkl8usHkeDDJgztO9uJOb4cpcRSZS1hjhGbLor6i3b05H06q0
 iC0Gf8xA=
X-Gm-Gg: AZFdTZdxGm4G8+cHObEKyjw/7O515AGzssTJLMFaDC4Rrw3y58YslC8ty8byTy9vbU1
 vJ4V6pO4ZvDICDHnheP2mLCsG+MrQfDXoxoBPdN8NcTG2sVaehYt/+X8AX7foLWMuNoPeiyBkiL
 UPJh8/V7N2AAEVAXexz4rcHeXe3/FjnxzFHanseJqQUOE78mbV33eTU6FZQa9tx2Nl8SOGpzwNa
 OYZ1HeFqWunIhhXLWieJjPUitSWPvpUC8eOxkUoSlyfn0yUuiC2oUiPTWUpYuuWfFSQl4SFO8yc
 KARwVj1aopOZoUhzTTPVWk7/OU4N1Dl3r4m0GCtZFxhiy0JC0DFOgF3nKRLvBe1fJrpW/iYRY5H
 IXSzv7+FKA/vmCekErsNHOXmW6Y4GotWPxPJG6PQCSd1bo46Cb8+SAStcXUEGeMxXoNyX7XJTov
 l57mamC8JOMDlL3WF/Hlc190p6sjhvf01f6rFQr5Ccas0+f+JHBD8OwqmbfT65yWWvZzhjzFQVP
 C/IKZDw759lTCkWpemGvSKC7HwTFicN9Zlwsj4OxJZJ7YX4cZYLROZYXMaLQM7wYABK99kfHpkq
 5Z840UUXuYjRhybsMozM3H4kFZnGM+g=
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id
 5b1f17b1804b1-4bbeb6eefb8mr40163185e9.3.1796389332326; 
 Fri, 04 Dec 2026 05:02:12 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173e9514csm5092905f8f.43.2026.12.04.05.02.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:11 -0800 (PST)
To: buildroot@buildroot.org,
	Bernd Kuhls <bernd@kuhls.net>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:09 +0100
Message-ID: <20261204130210.1525625-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261112192524.103778-1-bernd@kuhls.net>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/php: fix build on i386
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes build error:
> 
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
>  ext/pcre/.libs/php_pcre.o: warning:
>  relocation in read-only section `.text'
> /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
>  read-only segment has dynamic relocations
> 
> For details see:
> https://bugzilla.redhat.com/show_bug.cgi?id=2428281
> 
> No autobuilders errors were recorded, nonetheless a backport to LTS
> branches is advised because other packages needing the same fix showed
> autobuilder errors for older branches.
> 
> The build error can be reproduced using this defconfig:
> 
> BR2_i386=y
> BR2_TOOLCHAIN_EXTERNAL=y
> BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_I686_MUSL_STABLE=y
> BR2_PACKAGE_PHP=y
> BR2_PACKAGE_PHP_SAPI_APACHE=y
> BR2_PACKAGE_APACHE=y
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/php/php.mk | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/package/php/php.mk b/package/php/php.mk
> index 1bb25d0863..3094bc999d 100644
> --- a/package/php/php.mk
> +++ b/package/php/php.mk
> @@ -77,6 +77,7 @@ PHP_CONFIG_SCRIPTS = php-config
>  
>  PHP_CFLAGS = $(TARGET_CFLAGS)
>  PHP_CXXFLAGS = $(TARGET_CXXFLAGS)
> +PHP_LDFLAGS = $(TARGET_LDFLAGS)
>  
>  # We need to force dl "detection"
>  ifeq ($(BR2_STATIC_LIBS),)
> @@ -93,6 +94,10 @@ ifeq ($(BR2_ARM_INSTRUCTIONS_THUMB),y)
>  PHP_CFLAGS += -marm
>  endif
>  
> +ifeq ($(BR2_i386),y)
> +PHP_LDFLAGS += -Wl,-z,notext
> +endif
> +
>  PHP_CONF_OPTS += $(if $(BR2_PACKAGE_PHP_SAPI_CLI),--enable-cli,--disable-cli)
>  PHP_CONF_OPTS += $(if $(BR2_PACKAGE_PHP_SAPI_CGI),--enable-cgi,--disable-cgi)
>  PHP_CONF_OPTS += $(if $(BR2_PACKAGE_PHP_SAPI_FPM),--enable-fpm,--disable-fpm)
> @@ -361,7 +366,10 @@ endef
>  PHP_POST_INSTALL_TARGET_HOOKS += PHP_CERTIFICATES_FIXUP
>  endif
>  
> -PHP_CONF_ENV += CFLAGS="$(PHP_CFLAGS)" CXXFLAGS="$(PHP_CXXFLAGS)"
> +PHP_CONF_ENV += \
> +	CFLAGS="$(PHP_CFLAGS)" \
> +	CXXFLAGS="$(PHP_CXXFLAGS)" \
> +	LDFLAGS="$(PHP_LDFLAGS)"
>  
>  HOST_PHP_CONF_OPTS = \
>  	--disable-all \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
