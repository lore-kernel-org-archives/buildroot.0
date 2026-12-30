Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82B7606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 08:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AyWNpCFx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmPotiv8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AADAD8084F;
	Wed, 30 Dec 2026 08:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JRyhOUfxgfB2; Wed, 30 Dec 2026 08:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 386A98085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798621178;
	b=KpY2syy70KG70ahKb4ZpI2ryEwihy/bjMF/vigo3eqlhW1K81t2IXEQBp1R2Oq65DR0C
	 Jt2qUIQVp6q0fRliWX74LFst2XrHzcVIDla1nqYEUr5ISNuL25LZNGVyp9Z/g60+uupCx
	 R2wqmx+JD9C1UJR4HwJmXuduLy4U2pdwR6ASEr+q0XigrUB2nXFJ/bxyD2qv6FpeSHX5s
	 vFUTIUaxDDH/SwAvzPlNsFR5cOw6KdKYKbV2GBOj6dbsajdmsSN/EVsKAD4dJliW11/db
	 e1dMyoyB/1OpFVWDscoAIKd1DGIpYJdQSnDub5NUpFeNFQeH61C5hAF3GYiv9dvoGHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798621178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=VnRAWYPN3yFthNUZQvvPmLGT6HTNxliJRc2Vt5Sb3Bo=;
	b=RDOlE3cEkmtsNE2igVT7QYxTBR46vlVCiAiA2/VwWLe6EDpVujgqD771JV1kT0A2r90y
	 ZVbiyo+v/Ti/S1HWyoWU7pUlC+r4/5nTcWtUOlJGNphivKR64QYen1/qBzE0j3cDO/9en
	 qdGzidzdfFEqGcovbZolMJbMrLkX0ScpSaSFw+zwj7B4TePMEKF+QUmAIcpInDeDBADZ1
	 jw/enBFqc4xyQQ2vtpEdJ4aApdNS1Im0TRai2qqUQPc/4CF9o7ILgJ+sYeSLqaUb4uJ99
	 WwfTTpRiEvCUcIatyRJHPluObIgS7YTYh6St3uFOrgMNvyLKONOxIMjIFIBI1DFJyuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798621178;
	bh=VnRAWYPN3yFthNUZQvvPmLGT6HTNxliJRc2Vt5Sb3Bo=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AyWNpCFxAUn2dCAbkRs15dgq2cpPvD2jSIubuuAtoCVNdRxHhoVrx7cmiDxJAB9/9
	 4YWz6Ry1IG4juXdKMytCsRdx4PicsTtCkoSEcaxPmk6HvOaVdlej4Qc0BE8+Wbid3f
	 3gBpcHVA1DYoTfFR1ohIUUbqsPK6g4i3DsNlhfC8DaP7vm2UNugxMU3P0z3GYO29vY
	 c7dE06RlQUARxnijB3Vb8QsbjVe0/Md+CfWoxltyMSAJD5hLSon0TibbZAyJ0LpRHN
	 /vVufL2WLE3abmMRp5TNIHwODU21OROIld9sizzBUS0ccEw7mZPWW/8d/Ul/sFHio2
	 xt8bkB/vWGM+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 386A98085A;
	Wed, 30 Dec 2026 08:59:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E8AAA3F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:59:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD35340357
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:59:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XU3R08eMT3Kw for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 08:59:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1CEAF40354
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112c; helo=mail-yw1-x112c.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qmPotiv8
Received: from mail-yw1-x112c.google.com (mail-yw1-x112c.google.com
 [IPv6:2607:f8b0:4864:20::112c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1CEAF40354
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 08:59:32 +0000 (UTC)
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b8fc7740fcso63728647b3.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 00:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798621171; x=1799225971; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xE1lPqM4v2BoFA5p46xpHpJLFtbP+zuDju0OI06ez2M=;
 b=qmPotiv8BYNblPS849xYe2Ax7Y7SbYTA7TRw0KwjKYxxP3wKPnksJ95h4B8iaUW4ar
 2Z1kIjTbJm6kbu/BoBFHmSxbSNM41OdqzvqOz8CL5BTFfKAQYwrwJtnRxvMUxWpvzkiq
 aDw119HzpciSLr9RuAtS0d3ECiIve60ucsgMYBeXpdLeJy/bHNBzyYz79VCLu+Ju6bLE
 yb0XjMtR5DcaUsRioS5FThkki9PTWw05szYcmBYF8mU8l4ARsfQsmNfe+Pe6OnK/dhpw
 S/OWFoq0eYubGfNuTYiaF/zJKwRuHOdRKvoepgRpquVUq0Kx37wDsrnWn1snui+6gjk5
 EQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798621171; x=1799225971;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xE1lPqM4v2BoFA5p46xpHpJLFtbP+zuDju0OI06ez2M=;
 b=JURc2a/oREp6WAIZU8psWfMoh1cSwpLCzTbeR1AZa266kQ0VNigVK65JOQuwil4gSE
 Y6TAv3y1FKKYEInn+0ugW03A4b6AiqhMMCb9itTub4U2cPPzFwBdd9OwslfIWg2uw8ID
 RLqMvdeGsEt+3jSktHvybqB75n43ae2tuYIwRiTOU/LoaoiC3rIBTDdcCuSPwAP3c840
 o8IO64rdvdBHlTnRYr+BfzP7rz21RubuM9pKhFtiajjrB2EemTOKGoxT+h8JxlJzrLUy
 pO56dp2kr+ySwgTmrF526PJPcrve24h6di6ckuGNcFuA1nbfFaydChhtpzPi7mdxSvM7
 peXQ==
X-Gm-Message-State: AB4q+uGp/dkKfgdXoJva8E8PF3OneSy2ukBVzARoSsgTFsLlOayq033d
 nmrILVZA6KHQXNvg71CpMlYO7yYi3nOxAdbaLvaVhBkKRVNiNtrVBruyf72nsjoDmw4Rqs+B+yI
 2RSg84MVBncfq7UR2X4zSFbBF32eXHpyryaAq
X-Gm-Gg: AZFdTZfp39yQLD1CJnARs+1zjsb5K2qY7tazKnNAAsR05EUP2K5zYukgLnDhGdya/0I
 YE7ok1QF7pqI/PBmDZp7iGRNr3pyP15Jci0s4PfZ+NgVdwFq6tr/KkdbgIF7z24CdhAVtrZjG8m
 vCYl161B2MBa2adR9NZWudV8ETi3Zhhij1LcqGOzP2CfhCPowDwk64qjKAcwWVBzmyoJH8TeKtd
 O2t5JUiAAr8AW4KGBVQt8Y+LMIAKUJa+0nE3EBDgoJv8Q9UJ4rXviiCkwWBgfA1/HKtFjdKeyMu
 qbx7NOZgIhvyaEV874uv5xW0kBvCYng0/p4IYPTheqkZirmbusA4JjHoHU0hJ8aKJVNmt6oR5ev
 mQw5YYr5PfHW3iYZwl/BEAj14Lvs1tGSs2TlhkD/HXRlOXvlD0Qi40EI1ZcudgZOjboK+ce7AyS
 NNtxIp8a2kzcpwXumP1TYIBM2ky09U/9JqxLz11sKuQA==
X-Received: by 2002:a05:690c:f92:b0:8b9:d7b:48fc with SMTP id
 00721157ae682-8b919326504mr95524677b3.34.1798621171540; Wed, 30 Dec 2026
 00:59:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-3-d7b535efcf14@gmail.com> <ay-k-m5YBiqcWhSE@windsurf>
In-Reply-To: <ay-k-m5YBiqcWhSE@windsurf>
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Wed, 30 Dec 2026 09:59:20 +0100
X-Gm-Features: Aa3M54rEs19YGIp8tQRGhu0bJgigzhfzS4hxuiwHDsGOSUGtxhZ8cUnoNHhi3oY
Message-ID: <CAN7e4joixfOdPCzs_Ux=PULC3ic33aaL_QkBAS1d3x6ECWf=zQ@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH v5 3/3] configs/rock4b_defconfig: add
 support for Radxa ROCK-PI 4B board
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1549952787000143451=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1549952787000143451==
Content-Type: multipart/alternative; boundary="00000000000003ea240663d62070"

--00000000000003ea240663d62070
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,
my answers are inline below.


On Sat, Dec 26, 2026 at 12:35=E2=80=AFPM Thomas Petazzoni <
thomas.petazzoni@bootlin.com> wrote:

> Hello,
>
> Thanks for your defconfig. A number of comments/requests below.
>
> On Tue, Dec 08, 2026 at 08:34:02PM +0100, Jean-Paul Etienne wrote:
>
> >  DEVELOPERS                                         |  2 +
> >  board/radxa/rock4b/extlinux.conf.in                |  4 +
> >  board/radxa/rock4b/genimage.cfg                    | 40 ++++++++++
> >  board/radxa/rock4b/linux.fragment                  |  6 ++
> >  .../rock4b/overlay/etc/modprobe.d/brcmfmac.conf    |  4 +
> >  .../rock4b/overlay/etc/network/if-down.d/wpacli    |  1 +
> >  .../rock4b/overlay/etc/network/if-up.d/wpacli      | 50 ++++++++++++
> >  board/radxa/rock4b/overlay/etc/network/interfaces  |  9 +++
> >  board/radxa/rock4b/overlay/etc/wpa_supplicant.conf |  8 ++
> >  .../overlay/etc/wpa_supplicant/wpa_action.sh       | 20 +++++
>
> Why is so much stuff needed for WiFi? We have other defconfigs that
> supply a wpa_supplicant.conf and use wpa-conf in
> /etc/network/interfaces, without needing all those extra
> scripts. Could you have a look and ensure how you implement things is
> consistent with what we do for other defconfigs that have WiFi
> support?
>

When dhcp is configured for an interface via the interfaces file,
the dhcp request will be handled only when the interface goes from down to
up.
But for Wifi, the wlan0 interface goes up only once at boot when the
wpa_supplicant daemon starts
and connects initially to a Wifi network, if configured
However, if the Wifi network is lost at some point and recovered,
wpa_supplicant will nonetheless keep
the wifi interface up during network loss. In this case, when the wifi
network is recovered,
dhcp request will not be performed if it is handled directly via the interf=
aces
file,
as, as said, this will happen only if the interface goes up.
This is also true when wpa_supplicant switches between Wifi networks (if
there are several configured).
I saw that when the wpa_supplicant switches to a new Wifi Network, the IP
address of the previous Wifi network is still
assigned to the wlan0 interface.

To fix the issue the solution was to:
1) configure the wlan0 interface as manual in the interfaces file
2) starts a wpa_cli client in background when the wlan0 interface initially
goes up, to listen to WiFi connection/disconnection events
   from the wpa_supplicant daemon so that the dhcp request is handled
properly whenever
   a) wifi network is lost and recovered
   b) switching between wifi networks
   The wpa_cli client handles these via the wpa_action.sh script.

I'm pretty sure all boards will have the same problem. This is not
something board specific.



>
> > diff --git a/board/radxa/rock4b/extlinux.conf.in b/board/radxa/rock4b/
> extlinux.conf.in
> > new file mode 100644
> > index 0000000000..c8bf94a50c
> > --- /dev/null
> > +++ b/board/radxa/rock4b/extlinux.conf.in
> > @@ -0,0 +1,4 @@
> > +label Radxa ROCK-PI 4B Linux
> > +  kernel /Image
> > +  devicetree /rk3399-rock-pi-4b.dtb
> > +  append root=3D/dev/%MMC_BLOCK% rw rootfstype=3Dext4 earlycon rootwai=
t
>
> Use root=3DPARTUUID=3D%PARTUUID% here.
>
> > diff --git a/board/radxa/rock4b/genimage.cfg
> b/board/radxa/rock4b/genimage.cfg
> > new file mode 100644
> > index 0000000000..f9a756256d
> > --- /dev/null
> > +++ b/board/radxa/rock4b/genimage.cfg
> > @@ -0,0 +1,40 @@
> > +image boot.vfat {
> > +     vfat {
> > +             files =3D {
> > +                     "Image",
> > +                     "rk3399-rock-pi-4b.dtb",
> > +                     "extlinux"
> > +             }
> > +     }
> > +
> > +     size =3D 64M
> > +}
> > +
> > +image output.img {
> > +     hdimage {
> > +     }
> > +
> > +     partition u-boot-tpl-spl-dtb {
> > +             in-partition-table =3D "no"
> > +             image =3D "idbloader.img"
> > +             offset =3D 32K
> > +     }
> > +
> > +     partition u-boot-dtb {
> > +             in-partition-table =3D "no"
> > +             image =3D "u-boot.itb"
> > +             offset =3D 8M
> > +             size =3D 30M
> > +     }
> > +
> > +     partition boot {
> > +             partition-type =3D "0xC"
> > +             bootable =3D "true"
> > +             image =3D "boot.vfat"
> > +     }
> > +
> > +     partition rootfs {
> > +             partition-type =3D 0x83
> > +             image =3D "rootfs.ext4"
>
> Add partition-uuid =3D %PARTUUID% here.
>
> > diff --git a/board/radxa/rock4b/post-build.sh
> b/board/radxa/rock4b/post-build.sh
> > new file mode 100755
> > index 0000000000..3251ec0165
> > --- /dev/null
> > +++ b/board/radxa/rock4b/post-build.sh
> > @@ -0,0 +1,5 @@
> > +#!/bin/sh
> > +
> > +# Append debugfs in fstab if not present
> > +grep -F -q "debugfs" "$TARGET_DIR"/etc/fstab || \
> > +     echo "none      /sys/kernel/debug  debugfs  defaults  0  0" >>
> "$TARGET_DIR"/etc/fstab
>
> Why is mounting debugfs needed?
>

I've added that to debug some kernel modules like Wifi. If you don't want
it I can remove it, not a problem.


> > diff --git a/board/radxa/rock4b/post-image.sh
> b/board/radxa/rock4b/post-image.sh
> > new file mode 100755
> > index 0000000000..55038e3dd6
> > --- /dev/null
> > +++ b/board/radxa/rock4b/post-image.sh
> > @@ -0,0 +1,19 @@
> > +#!/bin/sh
> > +
> > +# Generate rootfs image for both sdcard and emmc
> > +
> > +BOARD_DIR=3D"$(dirname "$0")"
> > +BLOCK_NAMES=3D"sdcard:mmcblk1p2 emmc:mmcblk0p2"
> > +
> > +install -d "$BINARIES_DIR"/extlinux
> > +
> > +for b in $BLOCK_NAMES
> > +do
> > +     FS_NAME=3D"$(echo "$b" | awk 'BEGIN { FS=3D":" } { print $1 }')"
> > +     BLOCK=3D"$(echo "$b" | awk 'BEGIN { FS=3D":" } { print $2 }')"
> > +
> > +     sed "s/%MMC_BLOCK%/$BLOCK/g" "$BOARD_DIR"/extlinux.conf.in > \
> > +         "$BINARIES_DIR"/extlinux/extlinux.conf
> > +     support/scripts/genimage.sh -c "$BOARD_DIR"/genimage.cfg
> > +     mv "$BINARIES_DIR"/output.img "$BINARIES_DIR/$FS_NAME.img"
> > +done
>
> Instead of this, do:
>
> #!/bin/sh
> BOARD_DIR=3D"$(dirname "$0")"
> PARTUUID=3D"$("$HOST_DIR"/bin/uuidgen)"
>
> install -d "$TARGET_DIR/boot/extlinux/"
> sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/extlinux.conf.in" >
> "$TARGET_DIR/boot/extlinux/extlinux.conf"
> sed "s/%PARTUUID%/$PARTUUID/g" "$BOARD_DIR/genimage.cfg.in" >
> "$BINARIES_DIR/genimage.cfg"
>
> You generate a single image that will work on both SD card and eMMC
> because the rootfs is no longer identified by its block device
> identifier, but its partition UUID.
>

Will check.


>
> > +How to write the SD card
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
> > +
> > +Once the build process is finished you will have an image called
> "sdcard.img"
> > +in the output/images/ directory.
> > +
> > +Copy the bootable "sdcard.img" onto an SD card with "dd":
> > +
> > +  $ sudo dd if=3Doutput/images/sdcard.img of=3D/dev/sdX
> > +  $ sudo sync
> > +
> > +Insert the micro SD card in your Radxa ROCK 4B and power it up. The
> console
> > +is available on UART2 on the GPIO connector, 1500000bps 8N1.
> > +
> > +How to flash the board eMMC
> > +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > +
> > +The build process will also produce an image called "emmc.img" in the
> > +output/images directory. This image will be used to flash the board
> > +eMMC using the rkdeveloptool tool found in output/host/bin/
>
> This will have to be adapted if we have a single image that works for
> both SD card and eMMC.
>
> > +BR2_PACKAGE_BLUEZ_TOOLS=3Dy
> > +BR2_PACKAGE_BLUEZ5_UTILS=3Dy
> > +BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=3Dy
> > +BR2_PACKAGE_IW=3Dy
> > +BR2_PACKAGE_MDNSD=3Dy
>
> Drop mdnsd
>
> > +BR2_PACKAGE_OPENSSH=3Dy
>
> And OpenSSH.
>
Will remove.

>
> Thanks!
>
> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--00000000000003ea240663d62070
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Thomas,</div><div>my answers are inline below.</di=
v><div><br></div><br><div class=3D"gmail_quote gmail_quote_container"><div =
dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 26, 2026 at 12:35=E2=80=AFPM T=
homas Petazzoni &lt;<a href=3D"mailto:thomas.petazzoni@bootlin.com">thomas.=
petazzoni@bootlin.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">Hello,<br>
<br>
Thanks for your defconfig. A number of comments/requests below.<br>
<br>
On Tue, Dec 08, 2026 at 08:34:02PM +0100, Jean-Paul Etienne wrote:<br>
<br>
&gt;=C2=A0 DEVELOPERS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +<br>
&gt;=C2=A0 board/radxa/rock4b/<a href=3D"http://extlinux.conf.in" rel=3D"no=
referrer" target=3D"_blank">extlinux.conf.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 4 +<br>
&gt;=C2=A0 board/radxa/rock4b/genimage.cfg=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 40 ++++++++++<br>
&gt;=C2=A0 board/radxa/rock4b/linux.fragment=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 6 ++<br>
&gt;=C2=A0 .../rock4b/overlay/etc/modprobe.d/brcmfmac.conf=C2=A0 =C2=A0 |=
=C2=A0 4 +<br>
&gt;=C2=A0 .../rock4b/overlay/etc/network/if-down.d/wpacli=C2=A0 =C2=A0 |=
=C2=A0 1 +<br>
&gt;=C2=A0 .../rock4b/overlay/etc/network/if-up.d/wpacli=C2=A0 =C2=A0 =C2=
=A0 | 50 ++++++++++++<br>
&gt;=C2=A0 board/radxa/rock4b/overlay/etc/network/interfaces=C2=A0 |=C2=A0 =
9 +++<br>
&gt;=C2=A0 board/radxa/rock4b/overlay/etc/wpa_supplicant.conf |=C2=A0 8 ++<=
br>
&gt;=C2=A0 .../overlay/etc/wpa_supplicant/wpa_action.sh=C2=A0 =C2=A0 =C2=A0=
 =C2=A0| 20 +++++<br>
<br>
Why is so much stuff needed for WiFi? We have other defconfigs that<br>
supply a wpa_supplicant.conf and use wpa-conf in<br>
/etc/network/interfaces, without needing all those extra<br>
scripts. Could you have a look and ensure how you implement things is<br>
consistent with what we do for other defconfigs that have WiFi<br>
support?<br></blockquote><div><br></div><div>When dhcp=C2=A0is configured f=
or an interface via the interfaces file,</div><div>the dhcp request will be=
 handled only when the interface goes from down to up.</div><div>But for Wi=
fi, the wlan0 interface goes up only once at boot when the wpa_supplicant d=
aemon starts</div><div>and connects initially to a Wifi network, if configu=
red</div><div>However, if the Wifi network is lost at some point and recove=
red, wpa_supplicant will nonetheless keep=C2=A0</div><div><span style=3D"ba=
ckground-color:transparent">the wifi interface up during network loss. In t=
his case, when the wifi network is recovered,</span></div><div><span style=
=3D"background-color:transparent">dhcp request will not be performed=C2=A0<=
/span><span style=3D"background-color:transparent">if it is handled directl=
y via the=C2=A0</span><span style=3D"background-color:transparent">interfac=
es file,</span></div><div><span style=3D"background-color:transparent">as, =
as said, this will happen only if the interface goes up.</span></div><div>T=
his is also true when wpa_supplicant switches between Wifi networks (if the=
re are several configured).</div><div>I saw that when the wpa_supplicant sw=
itches to a new Wifi Network, the IP address of the previous Wifi network i=
s still</div><div>assigned to the wlan0 interface.</div><div><br></div><div=
>To fix the issue the solution was to:</div><div>1) configure the wlan0 int=
erface as manual in the interfaces file</div><div>2) starts a wpa_cli clien=
t in background=C2=A0when the wlan0 interface initially goes up, to listen =
to WiFi connection/disconnection events</div><div>=C2=A0 =C2=A0from the wpa=
_supplicant daemon so that the dhcp request is handled properly whenever</d=
iv><div>=C2=A0 =C2=A0a) wifi network is lost and recovered</div><div>=C2=A0=
 =C2=A0b) switching between wifi networks</div><div>=C2=A0 =C2=A0The wpa_cl=
i client handles these via the wpa_action.sh script.</div><div><br></div><d=
iv>I&#39;m pretty sure all boards will have the same problem. This is not s=
omething board specific.</div><div><br></div><div>=C2=A0</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex">
<br>
&gt; diff --git a/board/radxa/rock4b/<a href=3D"http://extlinux.conf.in" re=
l=3D"noreferrer" target=3D"_blank">extlinux.conf.in</a> b/board/radxa/rock4=
b/<a href=3D"http://extlinux.conf.in" rel=3D"noreferrer" target=3D"_blank">=
extlinux.conf.in</a><br>
&gt; new file mode 100644<br>
&gt; index 0000000000..c8bf94a50c<br>
&gt; --- /dev/null<br>
&gt; +++ b/board/radxa/rock4b/<a href=3D"http://extlinux.conf.in" rel=3D"no=
referrer" target=3D"_blank">extlinux.conf.in</a><br>
&gt; @@ -0,0 +1,4 @@<br>
&gt; +label Radxa ROCK-PI 4B Linux<br>
&gt; +=C2=A0 kernel /Image<br>
&gt; +=C2=A0 devicetree /rk3399-rock-pi-4b.dtb<br>
&gt; +=C2=A0 append root=3D/dev/%MMC_BLOCK% rw rootfstype=3Dext4 earlycon r=
ootwait<br>
<br>
Use root=3DPARTUUID=3D%PARTUUID% here.<br>
<br>
&gt; diff --git a/board/radxa/rock4b/genimage.cfg b/board/radxa/rock4b/geni=
mage.cfg<br>
&gt; new file mode 100644<br>
&gt; index 0000000000..f9a756256d<br>
&gt; --- /dev/null<br>
&gt; +++ b/board/radxa/rock4b/genimage.cfg<br>
&gt; @@ -0,0 +1,40 @@<br>
&gt; +image boot.vfat {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vfat {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0files =3D {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0&quot;Image&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0&quot;rk3399-rock-pi-4b.dtb&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0&quot;extlinux&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0size =3D 64M<br>
&gt; +}<br>
&gt; +<br>
&gt; +image output.img {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0hdimage {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0partition u-boot-tpl-spl-dtb {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0in-partition-table =
=3D &quot;no&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D &quot;idblo=
ader.img&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0offset =3D 32K<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0partition u-boot-dtb {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0in-partition-table =
=3D &quot;no&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D &quot;u-boo=
t.itb&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0offset =3D 8M<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0size =3D 30M<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0partition boot {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partition-type =3D &q=
uot;0xC&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0bootable =3D &quot;tr=
ue&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D &quot;boot.=
vfat&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0partition rootfs {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partition-type =3D 0x=
83<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image =3D &quot;rootf=
s.ext4&quot;<br>
<br>
Add partition-uuid =3D %PARTUUID% here.<br>
<br>
&gt; diff --git a/board/radxa/rock4b/post-build.sh b/board/radxa/rock4b/pos=
t-build.sh<br>
&gt; new file mode 100755<br>
&gt; index 0000000000..3251ec0165<br>
&gt; --- /dev/null<br>
&gt; +++ b/board/radxa/rock4b/post-build.sh<br>
&gt; @@ -0,0 +1,5 @@<br>
&gt; +#!/bin/sh<br>
&gt; +<br>
&gt; +# Append debugfs in fstab if not present<br>
&gt; +grep -F -q &quot;debugfs&quot; &quot;$TARGET_DIR&quot;/etc/fstab || \=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0echo &quot;none=C2=A0 =C2=A0 =C2=A0 /sys/kernel/d=
ebug=C2=A0 debugfs=C2=A0 defaults=C2=A0 0=C2=A0 0&quot; &gt;&gt; &quot;$TAR=
GET_DIR&quot;/etc/fstab<br>
<br>
Why is mounting debugfs needed?<br></blockquote><div><br></div><div>I&#39;v=
e added that to debug some kernel modules like Wifi. If you don&#39;t want =
it I can remove it, not a problem.=C2=A0</div><div><br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">
<br>
&gt; diff --git a/board/radxa/rock4b/post-image.sh b/board/radxa/rock4b/pos=
t-image.sh<br>
&gt; new file mode 100755<br>
&gt; index 0000000000..55038e3dd6<br>
&gt; --- /dev/null<br>
&gt; +++ b/board/radxa/rock4b/post-image.sh<br>
&gt; @@ -0,0 +1,19 @@<br>
&gt; +#!/bin/sh<br>
&gt; +<br>
&gt; +# Generate rootfs image for both sdcard and emmc<br>
&gt; +<br>
&gt; +BOARD_DIR=3D&quot;$(dirname &quot;$0&quot;)&quot;<br>
&gt; +BLOCK_NAMES=3D&quot;sdcard:mmcblk1p2 emmc:mmcblk0p2&quot;<br>
&gt; +<br>
&gt; +install -d &quot;$BINARIES_DIR&quot;/extlinux<br>
&gt; +<br>
&gt; +for b in $BLOCK_NAMES<br>
&gt; +do<br>
&gt; +=C2=A0 =C2=A0 =C2=A0FS_NAME=3D&quot;$(echo &quot;$b&quot; | awk &#39;=
BEGIN { FS=3D&quot;:&quot; } { print $1 }&#39;)&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0BLOCK=3D&quot;$(echo &quot;$b&quot; | awk &#39;BE=
GIN { FS=3D&quot;:&quot; } { print $2 }&#39;)&quot;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0sed &quot;s/%MMC_BLOCK%/$BLOCK/g&quot; &quot;$BOA=
RD_DIR&quot;/<a href=3D"http://extlinux.conf.in" rel=3D"noreferrer" target=
=3D"_blank">extlinux.conf.in</a> &gt; \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;$BINARIES_DIR&quot;/extlinux/=
extlinux.conf<br>
&gt; +=C2=A0 =C2=A0 =C2=A0support/scripts/genimage.sh -c &quot;$BOARD_DIR&q=
uot;/genimage.cfg<br>
&gt; +=C2=A0 =C2=A0 =C2=A0mv &quot;$BINARIES_DIR&quot;/output.img &quot;$BI=
NARIES_DIR/$FS_NAME.img&quot;<br>
&gt; +done<br>
<br>
Instead of this, do:<br>
<br>
#!/bin/sh<br>
BOARD_DIR=3D&quot;$(dirname &quot;$0&quot;)&quot;<br>
PARTUUID=3D&quot;$(&quot;$HOST_DIR&quot;/bin/uuidgen)&quot;<br>
<br>
install -d &quot;$TARGET_DIR/boot/extlinux/&quot;<br>
sed &quot;s/%PARTUUID%/$PARTUUID/g&quot; &quot;$BOARD_DIR/<a href=3D"http:/=
/extlinux.conf.in" rel=3D"noreferrer" target=3D"_blank">extlinux.conf.in</a=
>&quot; &gt; &quot;$TARGET_DIR/boot/extlinux/extlinux.conf&quot;<br>
sed &quot;s/%PARTUUID%/$PARTUUID/g&quot; &quot;$BOARD_DIR/<a href=3D"http:/=
/genimage.cfg.in" rel=3D"noreferrer" target=3D"_blank">genimage.cfg.in</a>&=
quot; &gt; &quot;$BINARIES_DIR/genimage.cfg&quot;<br>
<br>
You generate a single image that will work on both SD card and eMMC<br>
because the rootfs is no longer identified by its block device<br>
identifier, but its partition UUID.<br></blockquote><div>=C2=A0</div><div>W=
ill check.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">
<br>
&gt; +How to write the SD card<br>
&gt; +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D<br>
&gt; +<br>
&gt; +Once the build process is finished you will have an image called &quo=
t;sdcard.img&quot;<br>
&gt; +in the output/images/ directory.<br>
&gt; +<br>
&gt; +Copy the bootable &quot;sdcard.img&quot; onto an SD card with &quot;d=
d&quot;:<br>
&gt; +<br>
&gt; +=C2=A0 $ sudo dd if=3Doutput/images/sdcard.img of=3D/dev/sdX<br>
&gt; +=C2=A0 $ sudo sync<br>
&gt; +<br>
&gt; +Insert the micro SD card in your Radxa ROCK 4B and power it up. The c=
onsole<br>
&gt; +is available on UART2 on the GPIO connector, 1500000bps 8N1.<br>
&gt; +<br>
&gt; +How to flash the board eMMC<br>
&gt; +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D<br>
&gt; +<br>
&gt; +The build process will also produce an image called &quot;emmc.img&qu=
ot; in the<br>
&gt; +output/images directory. This image will be used to flash the board<b=
r>
&gt; +eMMC using the rkdeveloptool tool found in output/host/bin/<br>
<br>
This will have to be adapted if we have a single image that works for<br>
both SD card and eMMC.<br>
<br>
&gt; +BR2_PACKAGE_BLUEZ_TOOLS=3Dy<br>
&gt; +BR2_PACKAGE_BLUEZ5_UTILS=3Dy<br>
&gt; +BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=3Dy<br>
&gt; +BR2_PACKAGE_IW=3Dy<br>
&gt; +BR2_PACKAGE_MDNSD=3Dy<br>
<br>
Drop mdnsd<br>
<br>
&gt; +BR2_PACKAGE_OPENSSH=3Dy<br>
<br>
And OpenSSH.<br></blockquote><div>Will remove.=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">
<br>
Thanks!<br>
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">https:=
//bootlin.com</a><br>
</blockquote></div></div>

--00000000000003ea240663d62070--

--===============1549952787000143451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============1549952787000143451==--
