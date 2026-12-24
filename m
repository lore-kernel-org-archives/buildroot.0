Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298AB606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MCtI4GFD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 701B060C26;
	Thu, 24 Dec 2026 10:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KR-39tJ2eqTW; Thu, 24 Dec 2026 10:58:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AAE7960B6D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109901;
	b=Pi1rDb3si3eH5aiKiJhHTMmf1TImbJGHQiHJZvnTR3MNOFXKhpujTDJfZvdyjqQ8Jk2z
	 jks/P1RIKJ+JU8rvvThq8JnkTUB5nYo7fp0C9NOXxY+7Rc31odPUQBTE5jzOoLs0Gvh1g
	 /549RAd/ubmJKYUC6OH4FIfHQBLEp4xPevi+AxytnV3N4aPNE1mc47CHfQzgs6fbCfWUX
	 Er3w61aYRgJlKfaDS1+s+dIOglmYrS9Pzu8yMxICHECNSUJwxqKH/GeWUiYZq1NrFwoRL
	 n041TDK2+UMtNmm3QDqdnh6D/hZIrZjel5peM9SbbdcYg7lSHW7cbr2FGevRed2J70g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AoRo2KHUdQ66Grj+V4BS+/IIf4gdBNCskTmCrQudkLM=;
	b=AkmQO4eGxcvarcUARhARavDUy6ddvTFnwMH8hQVQUWyuAPj2dn/Rx5NTpSVv225DxJGN
	 qsWl0ahMrTv1t0VoU2CrBD81bTlL4hk9GB2XMMINQThv6lbNB38QtNHHaPQBb05oxEZQ7
	 QI4CZRNTt2ejSEx65N06ykTjnIt7CPdO+8qY0q+U/6pzPuisxx+D/RAtGD4zN31djgJ4/
	 nkROgJKdJcQ3Obtb4ZROZOdeXrqkJy6gSWWNZXWaobupsIPYwale4ltHb8rAzlca7nCCb
	 nYUIGtSLGN5ktHS8PUmSjMOO3kt359FpNS3YPnEIZMhV3jRe4hHWNb8DqmEz4oD3lrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109901;
	bh=AoRo2KHUdQ66Grj+V4BS+/IIf4gdBNCskTmCrQudkLM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MCtI4GFDotlUho3TCOX6sT/XBguA7SrrTvuAKjEmKC3mqzTkF4uWtyprdQttGJFu9
	 g3TCp9BXRQ9kNKROvVX/Ue7DaoW1uFQAXAWxwC/LaEH5rXLrMtgNF2OUl5Fs17HfvI
	 jOm8yQBx7tscOvtQXPofK/TB2IETzVeZQ5EQMvkSTRi0K/6xPTMe79VBw1JNosDQjk
	 GZx22vF0HtLT5O7UH8IH9Y1J951w0VKVmgDePZuTpL9/Sqt0rNRL0Ou/x2bl7ZjUXL
	 9pI4U/Wroi1IqMhWLRzQGlegLvENqW72WusWarj3jg4avCE7ZsKJaUVoCZJqijRuTb
	 cJ2GVGqUvBDwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAE7960B6D;
	Thu, 24 Dec 2026 10:58:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8051FD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 65DEE60B6D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Siq8qZSX3KR for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 379DF60BFF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 379DF60BFF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:16 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so26123445e9.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109895; x=1798714695;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=avvhanvDYzku/ECBBdoRltxoaTj3doFCqdb5pP0tp80=;
 b=DmE/V40EQz5rxmLD3WVGKgl76jQPilC7SBLl9y+tMQjy75ivq/cLKKk19iL/nGvLQ9
 Lv73fDmsofUWa2tfXu7qtxM17ihMdVtN0vfAWuKARG3u1CAemLoNXxDmhC94865Dt7nT
 dXMJogStVz6dSgFGkYnNmg4KbOL0rLa8PuWr3fmcpgJ14Ww6R481gF//HoEfL9Ga1S9o
 rMFyxu/7x89ZLbJN2SvNIZCURMSdvkBxjCTlcmVOvmGGxom14zD/vpQhZJsa2vSa/d5K
 amxsk+QE9uuICJsICNAFNgeuDIoAlIfUXfoYDrzU0K+vZLhtW0sSSbwUz2KZBed4OI7t
 QlUA==
X-Gm-Message-State: AB4q+uHadQSIsgw2bLgG0UOZny6bjrEl2Kyl3rWV3rMo0RxH6eNmocXr
 3h1nJDujWq8lpv3l8wYMOQYK0jX7ehESZpGexBehE8If6tDCNjhKHwVhyWUlK5BxI55b61QPeRU
 q8IoK9EA=
X-Gm-Gg: AZFdTZdg5cRcq3t/oVCyqY6ZdSSOriZmfN0p749z5iwQd3qEP3SMfveXQjTkprANSWW
 wYsF8nfdiy2heOKRU4Fm6Y4PcUhkz5Imwli4XzvGGSy73t6tXpbv5Ar2ggKLJ8HVhFy2u9mIkPW
 hn3ZPcElUweiYSIugc6jccWMaM7xzquU0rGMub2ymxrROeYl6FJEyuWavAdqK8J5W12saHckgPP
 EnzFIcL68kLHoQ/Mf7UPlCxz1bBnospJN9Oq8zvDrC51ONNviHWQ76QJO8HgkqsVpvuFYM37T1b
 //YjC/nkbPnvxCJfMQ5umLpWUBKYJ1vc6l2XIX1F7acgSD/kVVUsPzuZDjGfppp3IjiJnDkYUjV
 ogsNP70vQVyX8t0dNC+JkHlsEw+kFwpAM+Ah4Mx3bpOtlkzAeAAdV2HE3jb+d+RaC42HQGu+U/3
 kQv5g/cuHZDK0pOutZxnXVxMWoS5kvksHYWFKWWA6JmgxMkWiOgPPWdA7DxRfEBtb9UH0spdKo/
 f1mG/Bu5rkalWKylq47kpWxGvV6z8bMBBZshCr5hNpbY8I8fZcsEmZlUKwZB9sES/a9NV17mx9j
 3IDLO3A6dsVIWVmYvgM8IrECnT/GxaKZLZge6H34ngdVeWoyj+do
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id
 5b1f17b1804b1-4bdcf8ce2f8mr149335415e9.19.1798109894982; 
 Thu, 24 Dec 2026 02:58:14 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm422677625e9.3.2026.12.24.02.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:14 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:12 +0100
Message-ID: <20261224105814.687973-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210153559.3833334-2-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/boost: fix building MPI and
 graph-parallel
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Boost skips its MPI and parallel graph libraries when MPI support is not
> configured, so enabling these options can succeed without installing the
> requested libraries.
> 
> Select Open MPI and Boost.Serialization for Boost.MPI, propagate Open
> MPI's requirements, and select Boost.MPI for parallel graph.
> Configure MPIs target headers and library explicitly, since the
> target compiler wrappers cannot run on the build host.
> 
> Extend the BOOST_CHECK_TARGET_LIBRARIES pattern to not match
> graph_parallel for graph.
> 
> Fixes:
>  warning: skipping optional Message Passing Interface (MPI) library.
>  note: to enable MPI support, add "using mpi ;" to user-config.jam.
>  note: to suppress this message, pass "--without-mpi" to bjam.
>  note: otherwise, you can safely ignore this message.
> 
> Fixes: f64a740f3604 ("boost: New package added. Version 1.47")
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
> V2: remove superflous whitespace at EOL
> V3: actually send the patch intended for V2
> ---
>  package/boost/Config.in | 25 +++++++++++++++++++++++++
>  package/boost/boost.mk  | 18 ++++++++++++++++--
>  2 files changed, 41 insertions(+), 2 deletions(-)
> 
> diff --git a/package/boost/Config.in b/package/boost/Config.in
> index a76e00682d..55de357beb 100644
> --- a/package/boost/Config.in
> +++ b/package/boost/Config.in
> @@ -157,10 +157,22 @@ config BR2_PACKAGE_BOOST_GRAPH
>  
>  config BR2_PACKAGE_BOOST_GRAPH_PARALLEL
>  	bool "boost-graph_parallel"
> +	depends on BR2_USE_MMU # boost-mpi -> openmpi
> +	depends on BR2_TOOLCHAIN_HAS_ATOMIC # boost-mpi -> openmpi
> +	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # boost-mpi -> openmpi
> +	depends on !BR2_STATIC_LIBS # boost-mpi -> openmpi
> +	depends on !BR2_sparc # boost-mpi -> openmpi
> +	select BR2_PACKAGE_BOOST_MPI
>  	help
>  	  The PBGL graph interface and graph components are generic, in
>  	  the same sense as the the Standard Template Library (STL).
>  
> +comment "boost-graph_parallel needs a toolchain w/ dynamic library, NPTL"
> +	depends on BR2_USE_MMU
> +	depends on BR2_TOOLCHAIN_HAS_ATOMIC
> +	depends on !BR2_sparc
> +	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
> +
>  config BR2_PACKAGE_BOOST_IOSTREAMS
>  	bool "boost-iostreams"
>  	select BR2_PACKAGE_BZIP2
> @@ -258,10 +270,23 @@ comment "boost-math needs a toolchain w/ gcc >= 5.0"
>  
>  config BR2_PACKAGE_BOOST_MPI
>  	bool "boost-mpi"
> +	depends on BR2_USE_MMU # openmpi
> +	depends on BR2_TOOLCHAIN_HAS_ATOMIC # openmpi
> +	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # openmpi
> +	depends on !BR2_STATIC_LIBS # openmpi
> +	depends on !BR2_sparc # openmpi
> +	select BR2_PACKAGE_BOOST_SERIALIZATION
> +	select BR2_PACKAGE_OPENMPI
>  	help
>  	  Message Passing Interface library, for use in
>  	  distributed-memory parallel application programming.
>  
> +comment "boost-mpi needs a toolchain w/ dynamic library, NPTL"
> +	depends on BR2_USE_MMU
> +	depends on BR2_TOOLCHAIN_HAS_ATOMIC
> +	depends on !BR2_sparc
> +	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
> +
>  config BR2_PACKAGE_BOOST_NOWIDE
>  	bool "boost-nowide"
>  	help
> diff --git a/package/boost/boost.mk b/package/boost/boost.mk
> index 1dcc4a4b3a..b0db2146ab 100644
> --- a/package/boost/boost.mk
> +++ b/package/boost/boost.mk
> @@ -27,6 +27,17 @@ ifeq ($(BR2_PACKAGE_BOOST_IOSTREAMS),y)
>  BOOST_DEPENDENCIES += bzip2 zlib
>  endif
>  
> +ifeq ($(BR2_PACKAGE_BOOST_MPI),y)
> +BOOST_DEPENDENCIES += openmpi
> +
> +# The target MPI compiler wrappers cannot run on the build host.
> +define BOOST_CONFIGURE_MPI
> +	echo "using mpi : : <include>$(STAGING_DIR)/usr/include <library-path>$(STAGING_DIR)/usr/lib <find-shared-library>mpi <define>OMPI_SKIP_MPICXX=1 ;" >> $(@D)/user-config.jam
> +endef
> +
> +BOOST_POST_CONFIGURE_HOOKS += BOOST_CONFIGURE_MPI
> +endif
> +
>  ifeq ($(BR2_PACKAGE_BOOST_PYTHON),y)
>  BOOST_FLAGS += \
>  	--with-python-root=$(HOST_DIR) \
> @@ -181,7 +192,10 @@ endef
>  
>  # These hooks will help us to detect missing select in Config.in
>  # Indeed boost buildsystem can select a library even if the user has
> -# disable it
> +# disabled it
> +# Pattern checked is libboost_<library_name>* to also match libraries that
> +# install files with suffixes like "libboost_math_c99.so".
> +# Special handling is done for graph to avoid matching graph_parallel.
>  define BOOST_REMOVE_TARGET_LIBRARIES
>  	rm -rf $(TARGET_DIR)/usr/lib/libboost_*
>  endef
> @@ -190,7 +204,7 @@ BOOST_PRE_INSTALL_TARGET_HOOKS += BOOST_REMOVE_TARGET_LIBRARIES
>  
>  define BOOST_CHECK_TARGET_LIBRARIES
>  	@$(foreach disabled,$(BOOST_WITHOUT_FLAGS),\
> -		! ls $(TARGET_DIR)/usr/lib/libboost_$(disabled)* 1>/dev/null 2>&1 || \
> +		! ls $(TARGET_DIR)/usr/lib/libboost_$(disabled)$(if $(filter graph,$(disabled)),.,)* 1>/dev/null 2>&1 || \
>  			! echo "libboost_$(disabled) shouldn't have been installed: missing select in boost/Config.in" || \
>  			exit 1;)
>  endef
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
