Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56151606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e4KnIBQN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IgZXeRqU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 332EA605F7;
	Wed, 23 Dec 2026 11:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OLzbe9vP3aQa; Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6529960AEA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024228;
	b=JjyciaCse3lOX/rDE3sM9oE3diyD5MrjS+BFCyiEUxwHlGEIuI5DoDLNv1ZlAzGgQhwC
	 C/B/+gvc/bCpGVd7JlaxqCAnTnuGDgWA4+Xl0qVM3uS2si0X7idCr9XhqoOj/wCIU7DTK
	 2pUm4uaGxu1J6C7DOFw1LSN+8rxYWQ6EgEqyU4XnCXqfP/pJUoYuJEMqXR0/+88GKGEob
	 Tzqb2F3qi2nxx+7OiR+2VBDSSVNtKU9RfWcwz7py72ugq8kf/tCDYXxNjHFP4GMo6LmOa
	 WwZEE1hQMO3xxTIusQdHpAACbyWIW1qJXblkqMK6gObtpbhTIxWTANME/7R1fCe+mzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vbdenDxQ2gCYVm3eeSR2awJTr2Lw37GUlLNy39X+rEQ=;
	b=HndIDLGOhTPTrXhb95yCkWQuVa45eqUhDwkzFF7klCHDdpykt101CbpL7tn8dHcbtUY3
	 jIYa6Dj/YGtS+Ngbg+Uh+hGEgCLWiD5rb78sNOwGV8cEY3er4Ybe7FZ0xEzeI4vgiOzt9
	 m+/rtftUB4R9NnQrS6lUnvVbzsxuLJ/kPUkc43KBlR0TzFx+R5fvwrwtj+62bUR3Il9bf
	 Rxb6CoL0MOHScP2JLC5Tt/mlbmXeCOeiY4z8keurkh0YM2XIEhtCqYUo0JuO5knpegL/8
	 uDp8JbFm6c0YKAM42QVREjcBGL149/4NkqnKEMDBFOwGjDCfxDctH+y0vggHgKY20Rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024228;
	bh=vbdenDxQ2gCYVm3eeSR2awJTr2Lw37GUlLNy39X+rEQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e4KnIBQN95dRkeyY147ksTFVLYI4K8yAdPwTalbXIQYBiKRiC166ISI3YxroLflX1
	 PEOQ3F858LPAGkumpeenx29eKKPFydYExCm61njZhaIS9jSAGpmfk+DxCfAVdACZ4i
	 IjT2uyDJjo+bHP/d7+gjVXXONfwATAhG5OitpiEvJAsJh7BdDCjYefu65MIQGFmZd6
	 m8qf38v4J8V/HycwAEEpp5aTIQ3SB5O+OwfDZ5Al04hve9Cdc1HBwi1WMbKSWkrUpa
	 /xkQAAsnaDcrfhXDX9zs0c8wb9NvAeqBfhIsZVhLx19M/dFphXd3bAkjXyqFtF+oSO
	 2Orxy5SpMUivw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6529960AEA;
	Wed, 23 Dec 2026 11:10:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7914875
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6B06440B38
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jm0VDCARVJAS for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 48A7E40357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IgZXeRqU
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 48A7E40357
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:24 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKEgx6GAI6VShgKEgxiMEh; Wed, 23 Dec 2026 12:10:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024222; bh=SzAh40E8SM63qaIg3r0cQl0G3mQo5tAFuJD3aHI6brg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IgZXeRqUhEBou3671EjY1+jeSgBluTpr9rCTcqlgPeIvElclTmSc0C25++X5VUrQT
 xILJsDi1edm4JLXDZixFvfzSKWljg181JmDMhfU9X3KC3+6jyxPEKARRIr8s4pseBC
 wOMjKsw1bOHibMLf6BbJbeEPqeEoRSA8DYQHhOWiW4LOJdp5w3JovQVLSq5wSyKksX
 Yl2EVYP3Vu6h0H9E1+UJL6jHIdqY2bFcXLQhEcBEDaOU2YjpeU9sESdU6Hiw/rnLFZ
 HhU+fbjNHCAMURfXp5bHqg0sjLBnNKpwcbEbwbtS0//bCfU/Oo6bRvJbfe+XeTlZQU
 9T3v2d41qxsfg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:10:22 +0100
Message-ID: <20261223111022.1764847-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260624140645.185318-10-thomas.perale@mind.be>
References: <20260624140645.185318-1-thomas.perale@mind.be>
 <20260624140645.185318-10-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH3WhV3fMa4+CQgM9n/cvrtHsSZNj4xeG+iMBRNW/DBSxFxp+eHfFcuAOGt0kwREa1JirpkeDvIs+80O+vWOQJeYaTYCX4IAOPour+iT8ouOUWUPfs8t
 i4k81tCxn/figeFlPvHdgvmD4mLQr5gvwFeDOKBJHcxBrvDPAyn+qqw/1W/ScdxuWnm+EtlEVtSLfUXkb2/cz4v9/cjt4cNZOumlN40tNeblXokYA4pC2j0m
 rVH0CI2xWtjzC97+N2a/3lSbK1yzxhY6UWbw7sfqHMw+OfY+h7k5I2oYuV+QZrK2BASblUa0FG89UOBR8B/Yng==
Subject: Re: [Buildroot] [RFC PATCH 09/14] package/luajit: add details to
 vulnerabilities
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +LUAJIT_CVE-2020-15890_STATUS = fixed
> +LUAJIT_CVE-2020-15890_DETAIL = 53f82e6e2e858a0a62fd1a2ff47e9866693382e6

I compared the five DETAIL values with the old comments and checked
luajit-show-info. All five commit IDs are preserved and each appears
under its corresponding CVE with status fixed.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
