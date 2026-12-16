Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100DB606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 12:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n7sN6x6r
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE70A821F5;
	Wed, 16 Dec 2026 12:05:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcGu7tzJTAVF; Wed, 16 Dec 2026 12:05:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 745FF82161
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797422750;
	b=hz9uq7zbgAr5OSi3/G3dZjY484KYaeUceM79wiLIKlRxICqf4XXm6MMYfAnJjdWioA/j
	 r7p/VJAcnH0mkvj+M5H1lt5B0VjCD4No4NPePkUiDyDS4LxH9hlFsY6kdmUlloN2P/QvT
	 E0idmSNSqZ/AqnXW3lw0mcvDng/whXhlGKrWabOKD4YsPjqVVW1ziv/56h+GfBs5LlFDU
	 z6XRRC2bIvXuqCOBPxzKiLLDidaOq33QVnxXVqyfuOFnxk+ZUF3Z2eTKYor7m5IUV6Ik5
	 nqBlbodrfv8paVo2ARkD9GKa1Nm+bW55Kd0ExH0syufJ5wwggP9/D/190JcC5cRTf+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797422750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:In-Reply-To:References:User-Agent:Date:Message-ID:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aZsr1hoFlurDZUNTdZB6kSApqDPMs7hDhUZVEXRXUXk=;
	b=hTjpr1nadMpt9viq4tUj/gaCZ1K2EzOjS3hf8/e4Tj1x5R4LursDFbEYghw9gUl7BGSm
	 /rBXExHU58UaTp/LnF0PCjtk0NQaJaJDw7RReOccBNfkYs/+2pM2U74t2EnyONSebFa9b
	 y6hn4pLya0HLcx+blpmfArNw12H5PmtMgKYBLPHmyst8IRGdsbHKR/1WGjSkHtTecEYBk
	 YwnYA3ZITdgkahPiq4qx4QAMy8+OCl8VN9bkEfji8IH5/c79IrfXbU6g3fDEn5643InOB
	 88T6t4D4nEY8KQe22JfjViunaygzQoGX0PKrEe8gDfHX3U3JGyer8twaugd+rKZppqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797422750;
	bh=aZsr1hoFlurDZUNTdZB6kSApqDPMs7hDhUZVEXRXUXk=;
	h=To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n7sN6x6reOSjfTBXbxzNbMnFWFHnfB5OZeqhEM5fPBwqHu/J0JoxYAn9ZGAXsNwNt
	 /siSfNDwEOF9nDaRVgdujbhpigQ6m0yZezOf/0DarlPKoONezbxS5KhiN+NDbbbo/j
	 FV1xIS0HXJYEcTC4q2euZmBOCcgMbZF+ug1vieSDmi0wo2GHtcgL36BM57EDzHCdG6
	 13h7kSBo/GRqIAryEepFw0NydO2lytKx8j/hwiF+UYIyoDKZ5C8/eGzJx4oXMh+Uo/
	 R4v7tKVE+ZmUn7ml2I79xBLwOe3VKI0GdQcIIPz5R+3DK8bspRNLYRrQferpurzHW+
	 qi1eFnpQnBvjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 745FF82161;
	Wed, 16 Dec 2026 12:05:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 887DA2FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:05:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 85FCC4068D
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:05:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NKeP9d7yrvZu for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 12:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 064A44068C
Received-SPF: Permerror (mailfrom) identity=mailfrom; client-ip=84.110.109.230;
 helo=mail.tkos.co.il; envelope-from=baruch@tkos.co.il; receiver=<UNKNOWN> 
Received: from mail.tkos.co.il (hours.tkos.co.il [84.110.109.230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 064A44068C
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 12:05:47 +0000 (UTC)
Received: from localhost (unknown [10.0.8.2])
 by mail.tkos.co.il (Postfix) with ESMTP id F1E214405FD;
 Wed, 16 Dec 2026 14:05:11 +0200 (IST)
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org,  Etienne Carriere
 <etienne.carriere@foss.st.com>,  Giulio Benetti
 <giulio.benetti@benettiengineering.com>,  Fiona Klute <fiona.klute@gmx.de>
In-Reply-To: <20261216112456.1333587-6-angelo.compagnucci@gmail.com> (Angelo
 Compagnucci's message of "Wed, 16 Dec 2026 12:24:56 +0100")
References: <20261216112456.1333587-1-angelo.compagnucci@gmail.com>
 <20261216112456.1333587-6-angelo.compagnucci@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 16 Dec 2026 14:05:43 +0200
Message-ID: <875wwtzazs.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 5/5] package/cryptsetup: enable the kernel
 options it needs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Baruch Siach via buildroot <buildroot@buildroot.org>
Reply-To: Baruch Siach <baruch@tkos.co.il>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	T_SPF_PERMERROR autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Wed, Dec 16 2026, Angelo Compagnucci wrote:
> cryptsetup needs dm-crypt. With the kernel crypto backend, used when no
> crypto library is enabled, it also needs the kernel crypto API from user
> space (AF_ALG): it runs all hashes and ciphers there.
>
> A Buildroot kernel can miss them. cryptsetup then fails with:
>
>   Cannot initialize crypto backend.
>
> Enable them, like lvm2 does for device-mapper.

Kernel crypto maintainers consider AF_ALG insecure and deprecated.

  https://docs.kernel.org/crypto/userspace-if.html

See also cryptsetup 2.8.7 release notes mention of AF_ALG deprecation.

  https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/docs/v2.8.7-ReleaseNotes

baruch

> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  package/cryptsetup/cryptsetup.mk | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
> index 11657bf557..2afbe52564 100644
> --- a/package/cryptsetup/cryptsetup.mk
> +++ b/package/cryptsetup/cryptsetup.mk
> @@ -45,6 +45,12 @@ CRYPTSETUP_DEPENDENCIES += mbedtls
>  CRYPTSETUP_CONF_OPTS += --with-crypto_backend=mbedtls
>  else
>  CRYPTSETUP_CONF_OPTS += --with-crypto_backend=kernel
> +# The kernel crypto backend runs hashes and ciphers through the kernel
> +# crypto API from user space.
> +define CRYPTSETUP_KERNEL_CRYPTO_LINUX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_CRYPTO_USER_API_HASH)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_CRYPTO_USER_API_SKCIPHER)
> +endef
>  endif
>  
>  ifeq ($(BR2_PACKAGE_LIBSSH),y)
> @@ -64,6 +70,13 @@ ifeq ($(BR2_STATIC_LIBS),y)
>  CRYPTSETUP_CONF_OPTS += --disable-external-tokens
>  endif
>  
> +define CRYPTSETUP_LINUX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_MD)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_BLK_DEV_DM)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_DM_CRYPT)
> +	$(CRYPTSETUP_KERNEL_CRYPTO_LINUX_CONFIG_FIXUPS)
> +endef
> +
>  HOST_CRYPTSETUP_DEPENDENCIES = \
>  	host-pkgconf \
>  	host-lvm2 \

-- 
                                                     ~. .~   Tk Open Systems
=}------------------------------------------------ooO--U--Ooo------------{=
   - baruch@tkos.co.il - tel: +972.52.368.4656, http://www.tkos.co.il -
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
