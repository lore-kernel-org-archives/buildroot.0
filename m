Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF319606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LZ95zap7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GWJKfgIR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AA2181094;
	Wed, 23 Dec 2026 22:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJJEzMHAM007; Wed, 23 Dec 2026 22:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3036810D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066733;
	b=jYDDnK2V4qmIMu08Vl920rzcxw+77Tx29VdluNMcouX3ZV6ZGuSoIpFryL/va8IZF6/O
	 1/CmhEy9CEdKLFxVHHU9vAoCtBAtHE6DMVFrSOSwB0kltljL1igTEOVtN2kvLiz/5ABC/
	 rgpRNNpGpg0vUCT/0fy9H3dv1XTOZET5Bq7kGWf/Kb1AYNMdiC2Vq37yqjPPJmeFxflVs
	 HwyERP15EXjZ3UgePQf0hR+Ot7EOZWa9Zt5eMZbU7NfFPE2GMFSrMTrHgFDre/xxR6LnP
	 llg1trSOez40vK0TXvBCavGXDK8ZkJNWYjMbBZV9pw9UIcte2PLWv6svYg41mGDfuBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=w/9qZQ7Xry7z01J8xDsl1Bt6nRjkG3cd9FVR0Yi9yVY=;
	b=NYkL9DltBProg84q1mbHQR+/PlZ8UVne6P7ATotyiWahHZPmpMjm7ZIEqqQaZd7VzM9x
	 Pqw37wOomTrzhZjRFKIlW+cIR1fsmZQzseLX16d2gZepyu4Ay5y5pMn34+F8LVGSYNThZ
	 njZiDmIBNgo9eNqNREX3wJb1IEcSg6W8cG3TZyLOoiS8OcSTd5bPAYd+1jhis0GgdC24C
	 wtU6FhlORXk40roWQCRZx22H2mvm4nMmdEDxbloyv1YPLPheDj2w7qp4K5GPR0Hb/u++u
	 mRbctN+8kw7GiolmEhVHZ4kWmq+/Cfv/sAh0/dtgVl+rsmdnlmsyb8YxYgWK4/uf9yg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066733;
	bh=w/9qZQ7Xry7z01J8xDsl1Bt6nRjkG3cd9FVR0Yi9yVY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LZ95zap7nZIkMt4USDo+EcfDEK6stUiuupvOXtwj5FSck5O+HmN0kAjRyLRjr6fqJ
	 RrhcPTcew4xg1BRJ9nGSYLyUPAQqMMSBbVQh0Y2BdtuSZeUSzx6zqO4EZ8g1KeKKZa
	 ThA8tI7omMZ/G11Srhl/CLtqkA/ke2GKoQmyw2wgTmXylQtKrNGmphtOn+2s7xvIYO
	 5dfme4XOMbu41SbdK6lBk28OoL8YHEp5eGodRA0fdA8N5EHfK9HtqV19ndkqR7Qd1l
	 81D49wFn0UcmLCexq+zDIaUrDz6/ErbooW6TrTXr7q1OwqeAJGe2UgEaA8+FN/ITfG
	 jZJNRwPEvrVOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3036810D6;
	Wed, 23 Dec 2026 22:58:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96B1A2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 94966606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8xhE2-Gz3tjt for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88B74606A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GWJKfgIR
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 88B74606A9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIBxShthFSE1gVICxPwiZ; Wed, 23 Dec 2026 23:58:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066724; bh=WoARZN1xuopCcvuKMIAUbYUpreBQlJ6eEFRdcEgbYv4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GWJKfgIRFiQ4u/EAHz+s89RN8JK2k8jwVgnA8bVKAbB0hz3t/K7eiYejKYk4p0Nuu
 XfwJ5ztAqOwhGTi+BlYdpRbW09rMJaknZ3thSPo990FHfR1N230kmvKn42Uypens7U
 ENAlUalFOZH1H7TiCQ94uxIEaagYh6NWKLatp9BaSER4P2RPt6jIGRZ3MGu3MTJ9mP
 Pc7uyEhSdQUlfr5FfPGN29d2FHlGqvmYfZkQCP/NV2IEg3kE22/HdGxojrhpYE8vE9
 tK3owev9OKzQaUUz0yFuAGqplRIncn8ZbSB6BVA1YCis/uudUgqSXqal9xO8OHUe6S
 cvsERUHsXLQcQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Matthew Allen <matthew.allen@fleet.space>
Cc: buildroot@buildroot.org
In-Reply-To: <CAJ6usDqFCPOvmnxsHq+cACEs-iue4hYq9Ua+iepsqqW8f7MR-A@mail.gmail.com>
References: <CAJ6usDqFCPOvmnxsHq+cACEs-iue4hYq9Ua+iepsqqW8f7MR-A@mail.gmail.com>
Message-ID: <179806672439.962175.13912554025495959882@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL74rfRdoQB/dl8/VK+RdbsBzJUjR7EOYFwPprzBFXA4ZtGVjsdPRLSZjucvQK8F5kL5TVXEsHulsQkXCccAmSPr9haOfWkpNJLpNOw6X7ikVz5Z3/n4
 jaysxK7dxmsW+rn6VKs5HHSK8Y2lEYX0lfGTG4Cr7HamguZI1YwqtKYsSRp3sCSimpl/iUWOcnsdeimUBpwQ5q8dRFHVYafZhYTdPMYIQ9p2zifZFI0FMreY
 Has64UFmw/cMWNSYbDcouhyDzVnCseoyCC5JqNt9tFw=
Subject: Re: [Buildroot] [PATCH 1/1] u-boot: add an option to generate
 u-boot-nand.imx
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

Hi Matthew,

> +config BR2_TARGET_UBOOT_FORMAT_NAND_IMX
> + bool "u-boot-nand.imx"

The context lines in this copy lost their leading whitespace and git
apply reports a corrupt patch. I tried your October 29 submission
instead (https://patchwork.buildroot.org/patch/369/). On master,
printvars then showed u-boot-nand.imx in both UBOOT_BINS and
UBOOT_MAKE_TARGET. I suggest marking this older copy Superseded.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
