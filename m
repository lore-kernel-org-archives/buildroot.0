Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD88606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 12:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F8zTFl98
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D94A660717;
	Mon,  7 Dec 2026 12:54:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uVwPiW8eQUvR; Mon,  7 Dec 2026 12:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7AC4F606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796648052;
	b=e5mnZiJ/e61CVUJh7D4tCTvFHguRHtJ9h0BoBbSuMTBeQ+M1CfCMPbcmbn4ioNOBDllf
	 Yytgl3RSfmgfq6eUUBY+A3WbScafubOUqWHkkgprKlWmpsWJTscpVWjwebBV+1AsVxP4H
	 m0eeiY0U8b8nnNiZ+nmjKus+eT/A9KukNlDhP7MOliakhe73TgqbC6oN7vCTPIHwOkNP8
	 2idy27GWxJCmBQcYDr6HI7PFGSkVZZgcoHoF9+IMC4U3KReXpiB/qJdI9cUUSSjunlrcA
	 Chi3TQvZny8yAe8zilkJ7HHWrukkozPXFVZmiBxHlMHh3TPbwb95H1YPpqWm5uuLfmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796648052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=Os6BU81Xsrd9RM18kl1tcBuTR5b1dIZDp4qSHc4fA4Y=;
	b=mmPXepE3HV/9obWHWbHkPbzBxAbyJtVCcclIPsAkdW+y+RC/HbJNJE1zip8ThFNUgzM5
	 SdbRsqd2t9EI6QIts0sgNi1TR8yAjNhyoGc5y30OtPVxHx13fvoCpruYX59Uh4P8PXKyS
	 h4yQh9Ezy2Uu8zTAxvrOb53xxc/aOCWGEG58Nu3zBJkc2QyYkR0DNzrGMNlnCswSkLX7T
	 NthWZ0ZoI0Gl+giZB2q9swPdti4YmusnxJTCgzT3kV1680ikWM8qqZ8WbrQRxOPEjXec5
	 Y+XhNxXDr7n12zazE7GLEf4+MYKSJUGSkFUtU2kYYyQ8YVtwfDk/fG/FrNf5i1TGqsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796648052;
	bh=Os6BU81Xsrd9RM18kl1tcBuTR5b1dIZDp4qSHc4fA4Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F8zTFl986H2dMfUpV/9gVBXB77FxRuKR4fFU9r7O8NWShx9Df5T2bgaQhp7EcJxCb
	 peY5Y/G45p04E8K8Lo4/qiG9dpZYRqeczp6GLUXx1fOu2t42PyJ9fJsXkc8xnYXWlo
	 bVVxRkZs6n9rtW08tDgZmjogqu6CsPmzXwVTHuQb+EX3AS1Xd0IWaV4NNgss6Ph544
	 vUApthNJOwXMDYlPp2bDPCcbzYd1xcf4iv1sDgiEzd9XXqatT7fVR6JxuiY8hgW5BY
	 9RG+LKmfFbKGwd7jqdl60A4ewZukcvZFNbPsihDUPWW9wEfjF66GmKl689r3s4KEon
	 3hN1/mgOY7Mig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7AC4F606E5;
	Mon,  7 Dec 2026 12:54:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E59836A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:54:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 53E7880F39
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HyF1y4ORTcYr for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 12:54:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F405380D01
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F405380D01
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 12:54:08 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796648046; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:Hj25KKhqDTVWPvkYhwy84FVnne1H
 ahVP+BF1oBJeNOcBXx8MrksGIOVlGGdWPs807xlg0R4sO0zcXLXvp9LOiLOq6xPCXj1El+Pjska
 rn06G1kKz5WLC/0+bLCtNZnA8SkMgqqMzCLo4DMXa1rv6Ixt4onrd6ourT64w2zLGzQn5Uf2/tS
 3bUMqL1jEP2RsuYrqzg2oPwCPdIyBcp/8x1newyIJeYyXYsYWTU2euT/k/ZkePLAgYdyPqJ/Z8b
 junfdHI5MMhGSc6mpYFAhBl+lQWT4r7F0wXgGYXr0p8MGe+cM8CzQnAe6aOo0g9lpT6/2obV2Ru
 /ckLuYClUa7m5Q==;
Message-Instance: m=1; h=sha256: F29fzgA2Fl6r2epxzN9Xxa9wJ7mPI8D06MTsJDqlHUQ=:
 qZ/K7paABeRb7/z6yJyXGO3/GF71AooL27oq6G+ESng=, sha512:
 9y8SoWHB+sT+E0SKTpnqzgIRDx0ye8y1Qj1BgfN2/gXUToSWtcMkPJkKuaZELo3GnVmIoDzR4xOuhTa5HS1vZQ==:
 NUEY22k78L11M1prwVOgjSwg+9FvJvJaqtx1jKD05PJvzVW0hz5l+tzfWN4D/Dclse/mq7jABODypRXfX0sOrQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MbRfv-1yC4yD3MDZ-00jI4F; Mon, 07
 Dec 2026 13:54:04 +0100
Message-ID: <cc66755e-a2ff-49c0-89f4-d52cc412ad1a@gmx.de>
Date: Mon, 7 Dec 2026 13:54:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>
References: <20261206212631.445972-1-ps.report@gmx.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261206212631.445972-1-ps.report@gmx.net>
X-Provags-ID: V03:K1:c+vbcVUjECf2gStGD/8opKqna+UiP2Qo66WShTPVHTqtWT0XBgu
 vCfp9E/lVaQ1k9pKnT15TPFBu1C9I2AKblFwIh8lxsVaEuDmvv3k/08gaXt5Eo5ghNcMye6
 70+lLgWgiJ3ptbWGo96qeR9Qn72rI6D7/wjLnG8IXsCKod3Npd1O3hiDaLG8QRr89C+DY9e
 XpM0LJcZf1/qdpcKfB1cA==
UI-OutboundReport: notjunk:1;M01:P0:Yv1nHosdtX8=;3vfwFI2zX1Z2dXsOIHWhyY4BdsP
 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
 LnmHDrDOFr3kn/2oPuBVmIhXCR8g==
Subject: Re: [Buildroot] [PATCH v1] package/eudev: bump version to 3.3.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 06.12.26 um 22:26 schrieb Peter Seiderer via buildroot:
> - bump version to 3.3.1 (for details see [1])
> - remove 0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
>    (from upstream, see [2])
> 
> [1] https://github.com/eudev-project/eudev/releases/tag/v3.3.1
> [2] https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thank you!

> ---
>   ...util.c-add-missing-import-linux-fs.h.patch | 44 -------------------
>   package/eudev/eudev.hash                      |  2 +-
>   package/eudev/eudev.mk                        |  2 +-
>   3 files changed, 2 insertions(+), 46 deletions(-)
>   delete mode 100644 package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> 
> diff --git a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch b/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> deleted file mode 100644
> index 9241f19c59..0000000000
> --- a/package/eudev/0001-blockdev-util.c-add-missing-import-linux-fs.h.patch
> +++ /dev/null
> @@ -1,44 +0,0 @@
> -From 8c4317c7b76e15aa18f0c80678179599aedaad08 Mon Sep 17 00:00:00 2001
> -From: Fiona Klute <fiona.klute@gmx.de>
> -Date: Thu, 19 Nov 2026 21:43:53 +0100
> -Subject: [PATCH] blockdev-util.c: add missing import linux/fs.h
> -
> -In Buildroot tests using toolchains with kernel headers 5.10 (glibc,
> -musl, uclibc alike) building eudev fails with:
> -
> -blockdev-util.c: In function 'blockdev_get_sector_size':
> -blockdev-util.c:199:23: error: 'BLKSSZGET' undeclared (first use in this function)
> -  199 |         if (ioctl(fd, BLKSSZGET, &ssz) < 0)
> -      |                       ^~~~~~~~~
> -blockdev-util.c:199:23: note: each undeclared identifier is reported only once for each function it appears in
> -
> -BLKSSZGET is defined in linux/fs.h. The missing import is masked if
> -linux/btrfs.h is available, because it imports linux/fs.h in
> -turn. Except with kernel headers <= 6.1 [1], where linux/btrfs.h does
> -not import linux/fs.h.
> -
> -Systemd's src/shared/blockdev-util.c imports linux/fs.h, too.
> -
> -[1] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/include/uapi/linux/btrfs.h?h=v6.1.192
> -
> -Upstream: https://github.com/eudev-project/eudev/commit/8c4317c7b76e15aa18f0c80678179599aedaad08.patch
> -Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> ----
> - src/udev/blockdev-util.c | 1 +
> - 1 file changed, 1 insertion(+)
> -
> -diff --git a/src/udev/blockdev-util.c b/src/udev/blockdev-util.c
> -index 823b0dc5c..fc9355143 100644
> ---- a/src/udev/blockdev-util.c
> -+++ b/src/udev/blockdev-util.c
> -@@ -5,6 +5,7 @@
> - #include <fcntl.h>
> - #include <limits.h>
> - #include <linux/blkpg.h>
> -+#include <linux/fs.h>
> - #include <stdio.h>
> - #include <string.h>
> - #include <sys/ioctl.h>
> ---
> -2.56.1
> -
> diff --git a/package/eudev/eudev.hash b/package/eudev/eudev.hash
> index 58aa19b695..01118be832 100644
> --- a/package/eudev/eudev.hash
> +++ b/package/eudev/eudev.hash
> @@ -1,3 +1,3 @@
>   # Locally calculated
> -sha256  8fba6e4f49ea4b1938828a3c2e7cc48874816c68621386e527076b6477f5d6ef  eudev-3.3.0.tar.gz
> +sha256  4d43e291ae0bd4dae220742425f05726a374f4db105875160ae07fc8784d61c9  eudev-3.3.1.tar.gz
>   sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
> diff --git a/package/eudev/eudev.mk b/package/eudev/eudev.mk
> index 4510536eaf..93beaa905d 100644
> --- a/package/eudev/eudev.mk
> +++ b/package/eudev/eudev.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -EUDEV_VERSION = 3.3.0
> +EUDEV_VERSION = 3.3.1
>   EUDEV_SITE = https://github.com/eudev-project/eudev/releases/download/v$(EUDEV_VERSION)
>   EUDEV_LICENSE = GPL-2.0+ (programs), LGPL-2.1+ (libraries)
>   EUDEV_LICENSE_FILES = COPYING
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
