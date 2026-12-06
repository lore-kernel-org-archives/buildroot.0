Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECE5606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 12:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a+y+RFtG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ol9Hj6RD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CD1C80BDD;
	Sun,  6 Dec 2026 12:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KPhn0UGamgjf; Sun,  6 Dec 2026 12:03:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3085C809A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796558607;
	b=Ey8YDl9DhrkxQyjI32xJ8mIpFaY24o7F2bmMzqOoxYZaSdQZPwaW3/kpv7vE7YcRZCZt
	 4D7Iuh0nFEqC8fGskq5FMjmdpl7aKAw6nVxNBQKpIKchKlONpI3vq9myWrVfDddmRukwf
	 orSPsslt759gvZfK4ds6aW+SSd2hWjmuimHPTLdlgia3dZIidt1P8XtKWB1CJK9ynuHPO
	 pMlKe7yaPN/WCr2OhAw1PcasJwN2NIskqAoqQoNu0nfQLxyNfGm2z0dnorWoiQSYByGaq
	 1c2y+o9G45YRHVO8xWygOsoGUfSbk80SKXosrzuI/2Ml0r+19ky3WnvnjD2DAV44m5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796558607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=5zjsvbGTxhjAsHVGrMR8apVIsexrvlP4dcmrv66AkDk=;
	b=pCj5uI6AX79kcXYdUUOEQ4Td8n/mTEZGFCJRjG73IPjo2d5O3H4sNGczoTqbqEDAoDWO
	 HL3TQhZf5ze01oPRfcaRl/aBfoGMe4uRNepM4QpONVfAL+wMb4Yt0Pqfs7DQGyQaln3qw
	 brf6ne8auw0nqcePd7cGJJRxz/c2w/gDOs0FmBFAQOASZRL0JbUJXYmsIBWqiIAZLX5v1
	 Dbo3obFwdUxxeoRPbelrU5LKYK3BK8zg0Db/zLLFVa2EYaHqroqrLYcVLLzN0DRYCB97J
	 9P0/XtpK8mz73hp7gMv20z1fvF+0LwRdddUfiWQOwo3L3VaMmriJOsBmCmIjb/tB2+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796558607;
	bh=5zjsvbGTxhjAsHVGrMR8apVIsexrvlP4dcmrv66AkDk=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a+y+RFtGUU2ICLmgAycI6slCylEH1IQ4/95k6OZNAQBKlzZRuTd1bPV660Msr1+VI
	 J0zC3+JDZha9fViRPQOIdnLNsq8uxuoL7uaC5wghqmehqm54ttavjDCEWF5mDLlTCt
	 iYjaq/ShiLZzYwHZ8l7Q6eS/2p6ntceThWQoStU41PPlsQABE8/DQ7QvmCb2dSDsdP
	 8Mae4LMp1sSo7s4XX/jKiWr4Np+4wgI7uex9WwW62C/l+p71thIb4zfbwpoZ31byFt
	 sv8b5Jjk/RYNoV5wZ1EHWcyuN1Er+WSXo9mwTEOMGSWT+BDU/1wNGDv2q5Tfzc77zN
	 29EiMe4o56c6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3085C809A4;
	Sun,  6 Dec 2026 12:03:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A6BD131F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:03:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8BF4D400AF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sHQY1a6rfore for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 12:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 443714007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ol9Hj6RD
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 443714007C
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:03:21 +0000 (UTC)
Received: from [192.168.50.196] ([87.20.76.210]) by Aruba SMTP with ESMTPSA
 id aAxXxYwdpPJBKaAxXxzws2; Sun, 06 Dec 2026 13:03:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796558599; bh=XfW9qyXXPV9ajCnfxz1Eh4shjkSd2gWp8kIWfSZXAQc=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=Ol9Hj6RDKLta7xqVFjhB7VQyXRZsUYNMmpc4WGdIPROF1vZUOZCPnqpuOuABnNmJn
 hB+r2GhCymts4jiHjzJrqvRyEG5QKmd8J606Eqg85E6RrMgeYe2PAWNYOvsjq4mkal
 iLDeIx1I8fu6DLkEXByG2L6rY8GQehl1hisYh/1eYgiz7PaUR9mFC7NWMbJSHt1TBJ
 RyzKyCSp1Ee0t1VasjXPN9pZmTo0VthfhxlAB6Rb5UPIYFyqKI+o0W3vgqoCFE2oC8
 c3/vCqFLk+4Sk0UR/qDV7X4LxR+55g7LaOh9BsX/26l3SWouglfshWf91gpQN7Hi8s
 9skd4GFweRAJw==
Message-ID: <870bcb1a-77a0-429e-83b9-8e455ec43b65@benettiengineering.com>
Date: Sun, 6 Dec 2026 13:03:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, =?UTF-8?Q?Vincent_Stehl=C3=A9?=
 <vincent.stehle@arm.com>, Bryan Brattlof <bb@ti.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Heiko Thiery <heiko.thiery@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>,
 David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>,
 Eugen Hristev <ehristev@kernel.org>, Julien Olivain <ju.o@free.fr>,
 Damien Le Moal <dlemoal@kernel.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, Romain Naour <romain.naour@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
 <20261130095702.2521737-2-giulio.benetti@benettiengineering.com>
 <SY8P300MB0041AE1516B9DDBDDD134D00B54E2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <SY8P300MB0041AE1516B9DDBDDD134D00B54E2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-CMAE-Envelope: MS4xfLSU0cPX1/XQc3Pv2qUL/+pJTFyj7T80Qk/uuT8g4e3bAu6b9LKyNLzABJaDhfKTZqdCOBi5pO6Gd8r/m6wsi+mJEvs00xS2Hb3+y0ny6KdXCKXLiR2v
 M/vzaexQOaKLnAPvgUnroij2yGhRBT+2+vnZAa25kngcoqM00Y6LjwnWeTqB5mQn7EJpJ3/12DF4lIrsR56C8PIh8BHCndrcXSvVhEyBqK9qYpT+9qYtFL4B
 JIE4wxdv4H7WmiAql6gvnUgyPX4OgfVEwTjHASTcvQgi+F4IT4PwSdm1YkeWXuVmpK8uasgTq3hggDcgV/7w5uNbo07GyfQPerXtAQCFcczZizNB7PmblQrg
 B9OzN9ROVLU3cnAIIMCuXVEK9wIbPpBFpwcnoY1296LX0HfQ2UEJW240+9ZKVyitPJ0Kx8Y+YrPinFWIk9NHuaEp/wvBSD+QQhHEhzc5cjds49GE+Ys2zvmw
 AgIWgoLk9MDbUHy2pPac8woah5nD7MYUcChxHzg3Np1KZmyffcDRyXFLWP9MoYNnsAvwSosucNkRGi0p73szbVPcq8x0eVZJlgvEE+TNCrEt4Rl835xRv9Nd
 VjTsCpus3RaS/Mq65eeka2MrK1ExRhBep9yKDRZCjTUNYZQ4XOYvD5NngCSkjhIsTs8EKWJvxdQsajg2WywZT4XuUWufHB+4CmELtuQuFG01GGxCw5XcqLBe
 hzwKZp5E57tk6Sn44W3peXwq8ZI99TEvDpXAQ++TOAc1cr2WOVOtIbd7e1YqfxlOfetEu5U0yLHIJPKQMlj9SCYX6zU7AHauahVstXrHH3x1NNPbrTTvLjza
 RpdnCQHcdSBYaTfaP09r1ijZSSeWrbUHxcYbEZP7B9Fq53xFCHWC5D5nf9c06D7WuvmIlKTanKy7XxVTwSOs/daKBm0/x8lx7FlhvSUxY1PtBj/2yq0MB1l1
 jMlty6kKvuUfOD4Isnc0t6ZrbyHFKOm3RvFRro3RmKEQWrb0vZhiNXNkGYArCkbjq+MmG9/gsuGuAJEujPXM6bamdb+xPb2qzabR+BXJleEf8gsCxCKJtr18
 t9cu1hqGk5nZnaxQeo3tElwOL5Tjcsd1K4i8QAv4yXyioGvVjYwv7LjNgYN9j8Y5RngRMJPRROeqt+TbCjzzs7sb5S1I14rC/AND4B1+W3o4PQ/SkyExRsCM
 gyNQGzo6I9UAYI3v/L1y/9gZHglmNB2572R92AMFXqsRa6Bw9QASlzYttLd8qKA3sl6hHJOqL9c5ERvr1PB3ysRvTydi6JHUYjYkoZy5XNnOOKKbRTelK8R5
 nHh6FSTVymJlZaa3HaQVBz3iIx1V5A==
Subject: Re: [Buildroot] [PATCH 01/46] utils/check-package: add checks for
 genimage*.cfg files
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fengway,

On 11/30/26 4:07 PM, Fengwei Tan wrote:
>> The coding style of the genimage.cfg files is described in the "The
>> genimage.cfg file" section of the manual, but nothing enforces it. Add a
>> library checking these rules:
>>
>>   - indentation with tabs, according to the nesting level
>>   - position of the curly brackets
>>   - empty line after a node, except for the last one
>>   - one space before and after '='
>>   - filename beginning with genimage
>>   - notation of the offset and size options
>>   - GB, MB, KB units in comments
>>   - partition-type-uuid set for every partition of a GPT image, unquoted,
>>     using the genimage shortcut when there is one, and in lower-case
>>     otherwise
>>
>> The table of shortcuts comes from genimage's image-hd.c.
>>
>> Files generated from a template (genimage.cfg.in, genimage.cfg.template*)
>> are not checked, since they contain placeholders.
>>
>> Add the existing files that do not follow the rules to
>> .checkpackageignore.
>>
>> Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
>> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
>>
>> diff --git a/.checkpackageignore b/.checkpackageignore
>> index 25c668db54..69891c5c37 100644
>> --- a/.checkpackageignore
>> +++ b/.checkpackageignore
>> @@ -1,48 +1,89 @@
>> +board/aarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
>> +board/amarula/vyasa/genimage.cfg lib_genimage.CommentUnits
>>   board/amarula/vyasa/post-build.sh Shellcheck
>> +board/andes/ae350/genimage_sdcard.cfg lib_genimage.EmptyLineAfterNode
>>   board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
>>   board/arcturus/aarch64-ucls1012a/post-image.sh Shellcheck
>> +board/arm/fvp-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/aspeed/ast2500-evb/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.OptionAssignment
>> +board/aspeed/ast2600-evb/genimage.cfg lib_genimage.EmptyLineAfterNode
>>   board/aspeed/common/post-image.sh Shellcheck
>>   board/asus/tinker/post-build.sh Shellcheck
>>   board/atmel/flasher.sh Shellcheck
>> +board/avnet/rzboard_v2l/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
>>   board/beagleboard/beaglebone-qt5/patches/linux/0001-keep-jtag-clock-alive-for-debugger.patch lib_patch.Upstream
>> +board/beagleboard/beagleplay/genimage.cfg lib_genimage.Indent
>> +board/beagleboard/beaglev_fire/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase lib_genimage.PartitionTypeUuidShortcut
>>   board/boundarydevices/common/post-build.sh Shellcheck
>>   board/boundarydevices/common/post-image.sh Shellcheck
>>   board/broadcom/northstar/post-image.sh Shellcheck
>>   board/bsh/imx8mn-bsh-smm-s2-pro/flash.sh Shellcheck lib_shellscript.EmptyLastLine
>> +board/bsh/imx8mn-bsh-smm-s2-pro/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/bsh/imx8mn-bsh-smm-s2-pro/post-build.sh Shellcheck
>>   board/bsh/imx8mn-bsh-smm-s2-pro/post-image.sh Shellcheck
>>   board/bsh/imx8mn-bsh-smm-s2/flash.sh Shellcheck lib_shellscript.EmptyLastLine
>>   board/bsh/imx8mn-bsh-smm-s2/post-build.sh Shellcheck
>> +board/canaan/k210-soc/genimage.cfg lib_genimage.EmptyLineAfterNode
>>   board/canaan/k210-soc/post-build.sh Shellcheck
>>   board/chromebook/elm/sign.sh Shellcheck
>>   board/chromebook/mksd.sh Shellcheck
>>   board/ci20/patches/uboot/0001-mips-Remove-default-endiannes.patch lib_patch.Upstream
>> +board/compulab/iot-gate-imx8-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
>> +board/coolpi/coolpi-4b/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid
>>   board/freescale/common/imx/imx8-bootloader-prepare.sh Shellcheck
>>   board/freescale/common/mxs/post-image.sh Shellcheck
>>   board/friendlyarm/nanopi-r2s/post-build.sh Shellcheck
>> +board/grinn/liteboard/genimage.cfg lib_genimage.CommentUnits
>>   board/hardkernel/odroidc2/post-image.sh Shellcheck
>>   board/hardkernel/odroidc2/rootfs_overlay/etc/init.d/S09modload Shellcheck lib_sysv.Variables
>> +board/khadas/vim3/genimage.cfg lib_genimage.OptionAssignment
>> +board/kontron/bl-imx8mm/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/kontron/bl-imx8mm/post-build.sh Shellcheck
>> +board/kontron/smarc-sal28/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/kontron/smarc-sal28/post-build.sh Shellcheck
>> +board/lego/ev3/genimage.cfg lib_genimage.CommentUnits lib_genimage.EmptyLineAfterNode
>>   board/lego/ev3/post-image.sh Shellcheck
>> +board/loongarch64-efi/genimage-efi.cfg lib_genimage.EmptyLineAfterNode
>> +board/mender/x86_64/genimage-efi.cfg lib_genimage.EmptyLineAfterNode lib_genimage.PartitionTypeUuidShortcut
>> +board/microchip/mpfs_icicle/genimage.cfg lib_genimage.EmptyLineAfterNode lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
>> +board/microchip/sama7g5ek/genimage.cfg lib_genimage.EmptyLineAfterNode
>> +board/minnowboard/genimage.cfg lib_genimage.EmptyLineAfterNode
>>   board/minnowboard/post-build.sh Shellcheck
>>   board/nexbox/a95x/post-build.sh Shellcheck
>>   board/nexbox/a95x/post-image.sh Shellcheck
>> +board/octavo/osd32mp1-brk/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/octavo/osd32mp1-brk/patches/uboot/0001-Add-OSD32MP1-BRK-device-tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
>>   board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch lib_patch.NumberedSubject lib_patch.Upstream
>> +board/octavo/osd32mp1-red/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
>>   board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
>> +board/olimex/stmp1_olinuxino/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/olpc/post-build.sh Shellcheck
>> +board/orangepi/common/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/orangepi/common/post-build.sh Shellcheck
>> +board/orangepi/orangepi-5-plus/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>>   board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt-triggering-xr819.patch lib_patch.Upstream
>>   board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
>>   board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
>>   board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
>> +board/pc/genimage-efi.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/pine64/rockpro64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
>> +board/pine64/rockpro64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.PartitionTypeUuidShortcut
>> +board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
>> +board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>>   board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
>> +board/qemu/aarch64-sbsa/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/qemu/arm-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/qemu/loongarch64-virt-efi/genimage.cfg lib_genimage.EmptyLineAfterNode
>> +board/qemu/riscv64-virt-efi/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/radxa/rock5b/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>>   board/raspberrypi/post-build.sh Shellcheck
>>   board/raspberrypi/post-image.sh Shellcheck
>> +board/seeed/stm32mp157c-odyssey/genimage.cfg lib_genimage.GptPartitionTypeUuid
>>   board/seeed/stm32mp157c-odyssey/patches/linux/0001-ARM-dts-stm32-fix-stm32mp157c-odyssey-card-detect.patch lib_patch.Upstream
>>   board/sheevaplug/patches/uboot/0001-Remove-redundant-YYLOC-global-declaration.patch lib_patch.Upstream
>> +board/sifive/common/genimage_sdcard.cfg lib_genimage.PartitionTypeUuidShortcut
>> +board/sipeed/licheepi_nano/genimage.cfg lib_genimage.CurlyBrackets lib_genimage.EmptyLastLine lib_genimage.EmptyLineAfterNode
>>   board/solidrun/clearfog/post-build.sh Shellcheck
>>   board/solidrun/macchiatobin/post-build-mainline.sh Shellcheck
>>   board/solidrun/macchiatobin/post-build.sh Shellcheck
>> @@ -52,7 +93,9 @@ board/stmicroelectronics/stm32f429-disco/flash.sh Shellcheck
>>   board/stmicroelectronics/stm32f469-disco/flash_sd.sh Shellcheck
>>   board/stmicroelectronics/stm32f469-disco/flash_xip.sh Shellcheck
>>   board/synopsys/axs10x/post-build.sh Shellcheck
>> +board/ti/am574x-idk/genimage.cfg lib_genimage.Indent
>>   board/udoo/common/post-build.sh Shellcheck
>> +board/visionfive2/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
>>   boot/afboot-stm32/0003-Makefile-disable-stack-protector.patch lib_patch.Upstream
>>   boot/optee-os/3.13.0/0001-core-zlib-fix-build-warning-when-_LFS64_LARGEFILE-is.patch lib_patch.Upstream
>>   boot/syslinux/0001-bios-Fix-alignment-change-with-gcc-5.patch lib_patch.Upstream
>> @@ -982,6 +1025,9 @@ support/scripts/fix-configure-powerpc64.sh lib_shellscript.EmptyLastLine
>>   support/scripts/generate-gitlab-ci-yml Shellcheck
>>   support/scripts/mkmakefile Shellcheck lib_shellscript.ConsecutiveEmptyLines
>>   support/scripts/setlocalversion Shellcheck
>> +support/testing/tests/boot/test_grub/genimage-aarch64-efi.cfg lib_genimage.PartitionTypeUuidShortcut
>>   support/testing/tests/core/post-build.sh Shellcheck
>>   support/testing/tests/package/test_opkg/post-build.sh Shellcheck
>> +support/testing/tests/package/test_xen/aarch64/genimage.cfg lib_genimage.PartitionTypeUuidCase
>> +support/testing/tests/package/test_xen/arm/genimage.cfg lib_genimage.PartitionTypeUuidCase
>>   support/testing/tests/utils/test_get_developers/0001-package-binutils-change-.mk.patch lib_patch.NumberedSubject lib_patch.Upstream
>> diff --git a/utils/check-package b/utils/check-package
>> index aa10280f4d..f567e735c5 100755
>> --- a/utils/check-package
>> +++ b/utils/check-package
>> @@ -19,6 +19,7 @@ import sys
>>   import checkpackagelib.base
>>   import checkpackagelib.lib_config
>>   import checkpackagelib.lib_defconfig
>> +import checkpackagelib.lib_genimage
>>   import checkpackagelib.lib_hash
>>   import checkpackagelib.lib_ignore
>>   import checkpackagelib.lib_mk
>> @@ -159,6 +160,10 @@ SYSV_INIT_SCRIPT_FILENAME = re.compile(r"/S\d\d[^/]+$")
>>   # in a br2-external tree.
>>   BR_DEFCONFIG_FILENAME = re.compile(r"^(.+/)?configs/[^/]+_defconfig$")
>>
>> +# Match any name containing genimage, so that the ones with a wrong prefix are
>> +# reported.
>> +GENIMAGE_CFG_FILENAME = re.compile(r"genimage[^/]*\.cfg$")
>> +
>>
>>   def get_lib_from_filename(fname):
>>       if flags.intree_only:
>> @@ -176,6 +181,8 @@ def get_lib_from_filename(fname):
>>           return checkpackagelib.lib_config
>>       if BR_DEFCONFIG_FILENAME.search(fname):
>>           return checkpackagelib.lib_defconfig
>> +    if GENIMAGE_CFG_FILENAME.search(fname):
>> +        return checkpackagelib.lib_genimage
>>       if fname.endswith(".hash"):
>>           return checkpackagelib.lib_hash
>>       if fname.endswith(".mk") or fname.endswith(".mk.in"):
>> diff --git a/utils/checkpackagelib/lib_genimage.py b/utils/checkpackagelib/lib_genimage.py
>> new file mode 100644
>> index 0000000000..dc27183cda
>> --- /dev/null
>> +++ b/utils/checkpackagelib/lib_genimage.py
>> @@ -0,0 +1,407 @@
>> +# See utils/checkpackagelib/readme.txt before editing this file.
>> +
>> +import os
>> +import re
>> +
>> +from checkpackagelib.base import _CheckFunction
>> +from checkpackagelib.lib import ConsecutiveEmptyLines  # noqa: F401
>> +from checkpackagelib.lib import EmptyLastLine          # noqa: F401
>> +from checkpackagelib.lib import NewlineAtEof           # noqa: F401
>> +from checkpackagelib.lib import TrailingSpace          # noqa: F401
>> +from checkpackagelib.lib import Utf8Characters         # noqa: F401
>> +from checkpackagelib.tool import NotExecutable         # noqa: F401
>> +
>> +# used in more than one check
>> +STRING_OR_COMMENT = re.compile(r"(\"[^\"]*\"|'[^']*')|(#|//).*")
>> +
>> +
>> +def strip_comment(text):
>> +    return STRING_OR_COMMENT.sub(lambda m: m.group(1) or "", text).strip()
>> +
>> +
>> +def strip_comment_and_strings(text):
>> +    return STRING_OR_COMMENT.sub(lambda m: '""' if m.group(1) else "", text).strip()
>> +
>> +
>> +class _Structure(_CheckFunction):
>> +    """Keeps track of the curly brackets, to know where each line is located"""
>> +    BRACKET = re.compile(r"[{}]")
>> +    LIST = re.compile(r"=\s*$")
>> +
>> +    def before(self):
>> +        # One entry per open curly bracket: the words of the node's name, or
>> +        # None for a list, e.g. 'files = {'
>> +        self.stack = []
>> +
>> +    def track(self, code):
>> +        """Update the stack, return the list of entries that were closed"""
>> +        closed = []
>> +        start = 0
>> +        for m in self.BRACKET.finditer(code):
>> +            if m.group() == "{":
>> +                name = code[start:m.start()]
>> +                self.stack.append(None if self.LIST.search(name) else name.split())
>> +            elif self.stack:
>> +                closed.append(self.stack.pop())
>> +            start = m.end()
>> +        return closed
>> +
>> +
>> +class CommentUnits(_CheckFunction):
>> +    COMMENT = re.compile(r"(?:\"[^\"]*\"|'[^']*'|[^\"'#])*?(?:#|//)(.*)")
>> +    UNIT = re.compile(r"\b\d+ ?([kmg]b?)\b", re.IGNORECASE)
>> +    ALLOWED = ["GB", "MB", "KB"]
>> +
>> +    def check_line(self, lineno, text):
>> +        comment = self.COMMENT.match(text)
>> +        if not comment:
>> +            return
>> +        for unit in self.UNIT.findall(comment.group(1)):
>> +            if unit not in self.ALLOWED:
>> +                return ["{}:{}: use GB, MB or KB in comments ({}#writing-genimage-cfg)"
>> +                        .format(self.filename, lineno, self.url_to_manual),
>> +                        text]
>> +
>> +
>> +class CurlyBrackets(_Structure):
>> +    def check_line(self, lineno, text):
>> +        code = strip_comment_and_strings(text)
>> +        in_list = bool(self.stack) and self.stack[-1] is None
>> +        closed = self.track(code)
>> +
>> +        if code.startswith("{"):
>> +            return ["{}:{}: open curly bracket must be on the same line as the name ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, self.url_to_manual),
>> +                    text]
>> +        # lists can be on a single line
>> +        if any(entry is not None for entry in closed) and code != "}":
>> +            return ["{}:{}: closing curly bracket must be alone on its line ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, self.url_to_manual),
>> +                    text]
>> +        opens_node = "{" in code and not in_list and "=" not in code.split("{")[0]
>> +        if opens_node and not code.endswith("{"):
>> +            return ["{}:{}: node content must start on a new line ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, self.url_to_manual),
>> +                    text]
>> +
>> +
>> +class EmptyLineAfterNode(_Structure):
>> +    def before(self):
>> +        super().before()
>> +        self.after_node = False
>> +
>> +    def check_line(self, lineno, text):
>> +        code = strip_comment_and_strings(text)
>> +        missing = self.after_node and text.strip() != "" and not code.startswith("}")
>> +        closed = self.track(code)
>> +        self.after_node = bool(closed) and closed[-1] is not None
>> +
>> +        if missing:
>> +            return ["{}:{}: missing empty line after the previous node ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, self.url_to_manual),
>> +                    text]
>> +
>> +
>> +class Filename(_CheckFunction):
>> +    def before(self):
>> +        if not os.path.basename(self.filename).startswith("genimage"):
>> +            return ["{}:0: filename must begin with genimage ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, self.url_to_manual)]
>> +
>> +
>> +class GptPartitionTypeUuid(_Structure):
>> +    """Checks that each partition of a GPT image has a partition-type-uuid"""
>> +    OPTION = re.compile(r"^([a-z-]+)\s*=\s*[\"']?([^\"'\s]*)")
>> +    FALSE = ["false", "no", "off"]
>> +
>> +    def before(self):
>> +        super().before()
>> +        self.gpt = False
>> +        self.partition = None
>> +        self.missing = []
>> +
>> +    def check_line(self, lineno, text):
>> +        code = strip_comment_and_strings(text)
>> +        closed = self.track(code)
>> +        node = self.stack[-1][0] if self.stack and self.stack[-1] else None
>> +
>> +        if closed:
>> +            for entry in closed:
>> +                if not entry:
>> +                    continue
>> +                if entry[0] == "partition" and self.partition:
>> +                    if self.partition["needs-type"]:
>> +                        self.missing.append(self.partition)
>> +                    self.partition = None
>> +                elif entry[0] == "image":
>> +                    gpt, missing = self.gpt, self.missing
>> +                    self.gpt, self.missing = False, []
>> +                    if gpt and missing:
>> +                        return ["{}:{}: GPT partition without partition-type-uuid: {} ({}#writing-genimage-cfg)"
>> +                                .format(self.filename, missing[0]["lineno"],
>> +                                        ", ".join(p["name"] for p in missing),
>> +                                        self.url_to_manual),
>> +                                missing[0]["text"]]
>> +            return
>> +
>> +        if node == "partition" and code.endswith("{"):
>> +            self.partition = {"name": " ".join(strip_comment(text).rstrip("{").split()[1:]),
>> +                              "lineno": lineno, "text": text, "needs-type": True}
>> +            return
>> +
>> +        option = self.OPTION.search(strip_comment(text))
>> +        if not option:
>> +            return
>> +        name, value = option.groups()
>> +        if node == "hdimage":
>> +            # 'gpt = true' is the deprecated form
>> +            if name == "partition-table-type":
>> +                self.gpt = value in ["gpt", "hybrid"]
>> +            elif name == "gpt":
>> +                self.gpt = value.lower() not in self.FALSE
>> +        elif node == "partition" and self.partition:
>> +            if name == "partition-type-uuid":
>> +                self.partition["needs-type"] = False
>> +            elif name == "in-partition-table" and value.lower() in self.FALSE:
>> +                self.partition["needs-type"] = False
>> +
>> +
>> +class Indent(_Structure):
>> +    def check_line(self, lineno, text):
>> +        if text.strip() == "":
>> +            return
>> +        code = strip_comment_and_strings(text)
>> +        expected = len(self.stack)
>> +        if code.startswith("}"):
>> +            expected = max(0, expected - 1)
>> +        self.track(code)
>> +
>> +        if text[:len(text) - len(text.lstrip())] != "\t" * expected:
>> +            return ["{}:{}: should be indented with {} tab(s) ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, expected, self.url_to_manual),
>> +                    text]
>> +
>> +
>> +class OptionAssignment(_CheckFunction):
>> +    ASSIGNMENT = re.compile(r"^[\w-]+(\s*)\+?=(\s*)(.*)$")
>> +
>> +    def check_line(self, lineno, text):
>> +        m = self.ASSIGNMENT.search(strip_comment(text))
>> +        if not m:
>> +            return
>> +        space_before, space_after, value = m.groups()
>> +        if space_before != " " or (value and space_after != " "):
>> +            return ["{}:{}: use one space before and after '=' ({}#writing-genimage-cfg)"
>> +                    .format(self.filename, lineno, self.url_to_manual),
>> +                    text]
>> +
>> +
>> +class SizeNotation(_CheckFunction):
>> +    OPTION = re.compile(r"^(?:offset|size)\s*=\s*[\"']?(\d[^\"'\s]*)")
> 
> Would it be worth also checking other size fields in the flash section,
> e.g. pebsize, numpebs?
> 
> https://github.com/pengutronix/genimage#the-flash-section
> 
> Just a suggestion, could do it in a separate patch.

yes, this can be done but of course those options must be only set if
we deal with ubifs, ubi, jffs2 image types.

Going to do it.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
