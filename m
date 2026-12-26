Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81DD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WyDNFDhD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HzaHQrIv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B15DD40B44;
	Sat, 26 Dec 2026 14:09:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FDto-3HgWrFG; Sat, 26 Dec 2026 14:09:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CBE9040B25
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294151;
	b=JFCq7BhKUSDBkEw/U6KAcZASPhgxHZBUJ51jJLdadtF+PpKmUi42EvIkX1KlyzVf5RpF
	 eUHT6VG8KY3Nd3K89MLv5o8LanSx8QEnoj2big9ZCdIodNzcsq1BvGRHPVfg00Cwr2op1
	 KGhIl5XtXBAKaYz6DPjl2svtIPDgPUHYZr5sjTbTh4zgBkZ3ZAY3ijaED6I7eYVxYae+8
	 TsG3ty5fhj3Tong2XnYtP1DJ08NWfRRvGl5zlzwdFjoh6wf3XFNO2khepNft0wjgVLSR4
	 +/9gJ/0IrRZ2vqil5JvJZsPDWfuP/WG+X9nq6oiLg4amDqCMeSVUxXNwNxh57JBP8uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XY0YddJnR3bZpzddm7EYxMwLlR3CeG14ZAXxdayAOLA=;
	b=lJzeZav78xLUXWVXro4fZ4a/laoK8eGp76cWYHgtcLK4lOI/qMT0mOvbTsggiiNfRaXb
	 3+76kFmBVVGeN6F0XxbIVVHOLdZzQVRxU222jIN5rr897z2FxIjY68L05O57fonMKpsb+
	 //3T3ERgJt290oGHqI8Hwexmty277u7kFsXS4DNouMWi3D5BjkJPhVQqlqXHOGjx+DDG0
	 pdXTN/JfQ3VQoWOhbuXwh+5ErAASGR9Hsvz4dTQKVmSOuFs5/UHnReYdTeCAPQlhmveYT
	 BtWPzEgwAVDnhCAX+Bf9ZUyyAZ1aCGUSnBWCuBZ6W+RHc3zPTpbszG6KgIsxU6QuG0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294151;
	bh=XY0YddJnR3bZpzddm7EYxMwLlR3CeG14ZAXxdayAOLA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WyDNFDhDExHKKf208xhBnbP27rs3bU45CGeAvvAmAUNQkvbU4sCmIznPHCn0RMqfr
	 8Iu5/z3+VA8BTQuUSyZAKXFaS7JsyKwLlRS1mMqbs/R1kpVxYbPEe1jr6FljHcAv4a
	 ss5cXCpCsG/oZURk5YNGcYAqGQaAzaYqe5rO/M5DM05O4bg9Za3Qb2WLeQJvhC/DAM
	 hk8AGxz8GuiPmZrMkBGUQWxx39/wpPNM2bMrpP/i4tBw/+ocyjOxwk2UIJn1k+0EHh
	 nUNq+P9R/NJ8793sUEP0e6fbMFHhw9euOaXfyeVSyFubb23y7yLbmv73+9L3ofr8/I
	 CS65wg2YxjRUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBE9040B25;
	Sat, 26 Dec 2026 14:09:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 04EB62A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA605400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rMHbj-mDCwM for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:09:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 044FA40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HzaHQrIv
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 044FA40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSSCxFVxFbYILhSSDxh2kq; Sat, 26 Dec 2026 15:09:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294141; bh=8PszspMtMX8Y8lhR6VHv23c2iFwpIR3kvuavBdZqWTA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=HzaHQrIvZWe0y3zKRLshtptqVtcYPRz8dNJwF0UH78kKRSdKVM0V/croDuyJ/UMKy
 ZUSBEGYtef3jRBvfTIx/dzeJgC4VdupaposTchRpn4QqX8roktMLKFS15Vd3DoRetC
 Ty2SlAeIQdD1DGy2ZRhzAvkcvwZKaaG3ljspeFPEcBGc73v59KwR4jtfAUWN73z1/F
 siHMYAtXf6BSkhJ4VNCxxM/l+sRCVdID0ZQvN9eVLtiIIU+RrTmaonSBQHa6BsP5dg
 GzkiIi9NaO61bCNobmT5Wpgoo2nA+MYSF1N/SxEocW9Vg6kbyyRqlbLoxPbwLP5Vka
 +qBKIw1MHj+cQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-15-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-15-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 15:09:01 +0100
Message-ID: <179829414137.3279625.2468917877444341953@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIRz4UHGWVYqBkcnSYM/Y6jPHcfoslXOMNC+rfHiofO5gCWoPV4S+AYCpd5X3Jp0VFq9XvdgpcUfeslETn4fYOcUd/wJm1Eanz/IoDOuPucZ5kzAJGbj
 YYrP76k/lOrUFNlwhoT6H70WKr2Tabe48hRoWMmRNvLxhRoPmvwPMqwzSj+ZEl9acNtsHnVEV3KmJzy98+EKgIuV8dl2g9RzMjyPzmwjGeQnDHlz2hx3g1Ye
 vwpHvRg6UMzhBSj7H8hxMRkMPuoBu+8iEyy9OItsMGQGvi++VCvcSFDvbp2S5ZYM
Subject: Re: [Buildroot] [PATCH v4 14/15] utils/check-package: warn about
 symbols not recognized by a package infra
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +class TypoInVariableSuffix(_CheckFunction):

I ran the new checker over the package makefiles. Its one warning was
GCC_FINAL_M68K_LIBGCC_FIXUP in package/gcc/gcc-final/gcc-final.mk. The
definition has no HOST_ prefix, but the staging hook refers to
HOST_GCC_FINAL_M68K_LIBGCC_FIXUP. This looks worth fixing separately.
I'd verify which install step actually owns libgcc.a before renaming the
hook.

On 10/15 (package/mesa3d: drop the unused host Vulkan drivers)

> -HOST_MESA3D_VULKAN_DRIVERS-$(BR2_PACKAGE_MESA3D_VULKAN_DRIVER_PANFROST) += panfrost

I set the Panfrost Vulkan option and compared HOST_MESA3D_CONF_OPTS.
They were identical before and after the change, including
-Dtools=panfrost. The removed assignment populated a variable that the
host configuration didn't read. I checked the make expansion only.

On 11/15 (package/nxp-mwifiex: drop the unused make options)

> -NXP_MWIFIEX_MAKE_OPTS = KERNELDIR=$(LINUX_DIR)

I expanded the module build and modules_install commands on both trees.
Neither passed KERNELDIR. The kernel-module infrastructure reads
NXP_MWIFIEX_MODULE_MAKE_OPTS and already uses -C for the kernel tree. I
didn't build or load the driver.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
