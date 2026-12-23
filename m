Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7F0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kmRB1P1i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ch9f4Yxe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 572E840C44;
	Wed, 23 Dec 2026 22:58:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7VZxAImoyaxG; Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 736FE40C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066726;
	b=UPGhvVlPtahpgShtxeofCOOYSUnz0PoL4RgihvS9WmAo7KdfOpkeOEdzD/VNnfEo4QJq
	 RU8xp205v9Vr9WrBmGQ/tvSHYkhr7yZ9PyMjIh4s1rRGuMYn2xDEa7vB0Idm/huI+Dkkn
	 iHZUcaVGHsUhlf0kxsjmts9T0B3MbHHxL3LE52UCsnTGUqzbRGadSpfjpsMBs7D+ZE7p3
	 CG/aLQQTcuuLLyDT3SSfp4Yrt5b+LA8kAiDMVUnkzt6aY+YMdXbQXCUj9bylgeKotVUdo
	 ccMCY7Ac26nan4tzx7RvlxVjTV+l+QtfkrZvZVTuPyWhTWVp4V0dexCf9lKuZFsAwwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DsjeruN+ZYHb8UtXEC/quY/OCQBb1EPx05MIIxPFfz8=;
	b=dghME4bsjMSt0er15NkZFs6D20mR9hmuce5ryPCCd+ezwo3mx2wlAMc8LrV5RziKEbCn
	 UeR88zGaJ/ReFo97dHDx1aaS+84G8HTXAk1V2NJtiFg578qj3J0+meU3j1S5U99P8DcWb
	 N/o5jfwY+BbXKHv99bEajQx3IGSmbM3919nNnA/yXragKog4Pf5X9oDV18U/BieDAXAIf
	 kjZ/lz8abK/RkW9rLJ159v+k48LpjtGvmlRgrDcsLVNEoRxJ6d5o6AfE1G7bXmhBuNHs3
	 Auhh2jTZZoIHTUB2VE0rfPOIX4XoapWWn9kF93BR9sD/2m/PYLH16x3bM8bXmZJJ+ZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ch9f4Yxe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066726;
	bh=DsjeruN+ZYHb8UtXEC/quY/OCQBb1EPx05MIIxPFfz8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kmRB1P1i7KqzGRU6Tu8P/094P+oI71r/bdept9/3WvPm2N36JskiwYYFMSKVubDOJ
	 RmbZwLh2KafICQDSXU0u7UOB9iTYGM8z70Bcg84YT5WlPzR882dnuX0/H3eVMmoA7/
	 JuDQRCAy4BWdjWscWm+hktkgz5q03KIXFgkLCKTOrDtaqqq0EtgNhqFCQ0survzKSu
	 ofodgpybctk5QJUhGeU+tPD0ciXMx2eVG9uJ8dsohYbv3W/eDqyN8Ce7ob96pcl5QX
	 xEo+SHqwL1jK/EkjOuOlKFMMjDio6P2QM9zm9y2QRIJgy3R+chnaKmF0QJUADpqByG
	 9TyCiSL7AkJfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 736FE40C24;
	Wed, 23 Dec 2026 22:58:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 47B716C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 36C4B40C3A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GcBcUyXCtSTV for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1368C40C24
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Ch9f4Yxe
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1368C40C24
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIBxShthFSE1gVIBxPwiK; Wed, 23 Dec 2026 23:58:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066723; bh=YTZpo9vBQXptqTpOFLrQkM9gu5uuiPkSQmPi6HTdtqo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Ch9f4YxeQ00jmYJ3i/h/AXHVwqOZBoVUH2YRZY6PP5nKKcV8NVTIr6pRV+QXEnT5i
 3d/I1TKeoJ6M3AbzxFOP2SRxxH0ZvyXaWFjQ0srPWU7Zck/ug+MjG8faLpd19y+4Ys
 n7WxqcW9PRnmOSNzzvh4tdTDWEPsrTPHiB9lGM/ZdbYQuFn9Sx0BZ+C82WVtVDU6iy
 1H1JAHR07DP+btoK34733Q4acI69btizghYI5qwowyPxmyeCeXUYh07G1PpCxnkavj
 36cR6KmZdlPcr2poyy43BY2zS7+JH9Fe9mM1+nEy5Z92dT8jMDel4zAAyLapy/nPDS
 TYPa9bLU7TIlg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent =?utf-8?q?Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250411172944.1379043-4-vincent.stehle@arm.com>
References: <20250411172944.1379043-1-vincent.stehle@arm.com>
 <20250411172944.1379043-4-vincent.stehle@arm.com>
Message-ID: <179806672372.962175.17520151561898031456@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG581ze6oXlCpEsDSwVQuYMw4QRtVLmPfFDYK5jhENH5b3hDQ9EUGRZjyT1dHUZoNKFygukST3FrG1Ebf35Gdf/Q2yPgpHYb7yV4+xPS+OmzFEZ2J2om
 +z2RWnIOfCe14yysBznTDMZcT8i5SsrVPRMTsF2HJduBzZv++0DL7CpeHc+zBIk/MYA+cKMpEIYM/RZd0iMOsDPvQ4tPMGUBN97bJ88YD0u5+bzKtNqyJgey
 XN2IxtMc6xjlrEMBy7KVCg6Pm/C/vev/+Bh0Kri14w8=
Subject: Re: [Buildroot] [PATCH 3/3] package/edk2-non-osi: add custom
 version option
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

> +	bool "8c09bd0955338db38813e0d8ae1faa634f545f73"

I kept 7ac12d81e02b323bffdf1ef3c188ea33c2185c91 when rebasing on master
and verified the default, a custom tag and the empty-value error with a
dry run. The updated default is already in
https://patchwork.buildroot.org/patch/3854/. Could we mark this copy
Superseded and keep the discussion on v2?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
