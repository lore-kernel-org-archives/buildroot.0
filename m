Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAD8606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gTa884zP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JO7tn/Jc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E2DD80A5A;
	Sat, 26 Dec 2026 14:08:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hrGqTHTXlsuo; Sat, 26 Dec 2026 14:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A6C5B80E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294089;
	b=gkPpDsq65NkfAcZkglzpcCNf4fKN/VWQsRz4hA+7UM5oHusK68Tk0YXibGjq8pOE7jcR
	 kB1qoQviHSJYsH2WoahN2uF5NTOXBFFa0GYgxcKJdFU3vAmtIEtQ/9KglunD/LX0l5lFf
	 CIBoKn2JLAjSAgX12bIsN5+28M+kZZ3OJm0/NG6YzzNCKiZ7nGWX2fzTDvseMR+bGbkmp
	 0GNptIX+RJDt5E/9J1Ed9O7iX5AGYfXeIRczhYga+tqDHeIo8mHrk2AHyxB0ZGIpGFrF+
	 pxbaMmcsgdhc2aemkXBWOctB3z/niITTrCrO/Px/gwSDXA17H+Uvd/WIWbxeBjPDInA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fx17jweBIkymXUwT7SP+caVfp2+wm1CwAuWLziU4XJY=;
	b=oMahe/uAR0qa9/eG5I0Q+qw02F2P9PPEwRZxqLQiJFbtxgcngVdxMA7fv+ssRp5CPS5k
	 5TbsCwr/OIZwDpdxA69XhK0CJyFVv3WuFTI7Ls4v1pTKGTNep0E61Qe+uts9xat38EdD6
	 cmAsrqQlGwmbL+Yww6oztzhjvh56WpTCo+HUdYOisCzJLM1kKzt17F0z1iMnpmFsJagaC
	 QKdPRcskAcEk8J1YHBO7WJ6o9CyCAbpvFLqRvSGvygqq3LJ2kAo/l8x6Tj6vOB95kaSuQ
	 fXRNPo626sdy3rM+7Nq1PLo5hyWwn/d2Egx2VkGDqvbIwOa+ZgKG/evbacIvLGM98+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294089;
	bh=fx17jweBIkymXUwT7SP+caVfp2+wm1CwAuWLziU4XJY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gTa884zP87VhgIW2WqORDNNegZll7ye3BYT1tvZyV5zZ52lG5gsGdsfQIE6r7awGI
	 YYwVlxLVTRxLL6oemzFEuRTycq1IkOrWxfHr4yKhS2leIHL69e9WsgsT4O2t6kzMFh
	 IrIGbnrWqzvIPXa7F5pPLEaXUygU2AaleIN9Ow3cCAJuqk5QPnmS7mARX1ILGHYhql
	 IGSGZjfmoy91rfh92DRZ/fhE02ygJmJi1TM6mZqvO2IeOEzoOyfCoAQp0IN01eC116
	 Ixy0D7u1sHi4H9zNL3mQWPkShJ1jQgypNcpDSeco525mI2T40sdiqI5JknHjizLWkW
	 mmvMCOPPIQPhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6C5B80E1C;
	Sat, 26 Dec 2026 14:08:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DD5601A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF1FD60602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mHUu9hGkipII for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EAC00605FA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JO7tn/Jc
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EAC00605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSRJx7XUkct6mhSRLxIJoy; Sat, 26 Dec 2026 15:08:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294087; bh=ABHyxOBNMM1TBfwex/yKPjPM4MhrshbDsOT4ZV+WbvU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=JO7tn/JcNyPLJIJ6o42XUurpgx/iyzN1XyfQCBSwnaFx/BJxSHWCXLkIZhsUKaPYr
 uK8pyty/LwuXEP7+wnBIBFLWRMLW3KdbKo6cNDgjUoxqk6ppE1+hTAx9dBrltpQkUz
 pBRVVvz6PXc3oP/1HlLfpFkKTrTERQTAi9LhySyXYs1+PvST+ZryYpMa779+92KtMY
 9/6g3Ble7GgxQyGqeDpIXDfXcbNbxbwgGgxAhCOuEIZiTPFnE4uagpATJAPrSjLsNu
 pdYhJ52O4Jwgyqwnhp9tqTiC63UMVWhOwaQ/J+qG5B1dTnYK7WLx2poTSVPk0P2OQf
 t3p7heFEYjYIw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-16-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-16-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 15:08:07 +0100
Message-ID: <179829408755.3112765.13439417680777324226@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIeCyYkS7jYADMhlp03My1Osb3nk+0CGErbmfGf06CarZALYkEaHy0y1zHAzZXMrsqxkvbOfIZuf5mBRtNBY6v7fsvk4zcHe/d8QShjbvLOZD0Mu9nuw
 +VSJ6hSvmcvN2+zJ6pWd29p005kUPcdEduS7udPxWR10vL/roWLcRZ0BWy0+bmAlpXsRGJH3kev1CeLy82kEWoccgRwKxDck/mQmfkMZqqYLue7kDMRglkk+
 PQVIMaaVZ5TjUlmMMM5ABfaG0e8bBrz1CIhVlbOzbdYDu/gQAqhoM4LuQDz99/Q0
Subject: Re: [Buildroot] [PATCH v4 15/15] utils/check-package: warn about
 disabled install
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

Hi Angelo,

> +        self.INSTALL_STAGING = re.compile(r"\s*{}_INSTALL_STAGING\s*=\s*YES".format(self.package))

I tried a generic package with PROBE_INSTALL_STAGING := YES and a
staging install command. The new check says the command is never called.
Using = YES removes the warning. The same issue occurs with ?= YES when
the variable was previously unset.

I tried replacing the assignment part of the staging pattern with this.
Both fixtures then passed the disabled-install check and the 425 unit
tests passed.

    \s*[:?]?=\s*YES

Images and target use the same test. A conditional default still needs
care if there was an earlier assignment.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
