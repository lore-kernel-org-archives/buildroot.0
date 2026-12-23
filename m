Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27525606A339
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F1y7AOTe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=So7Ai86R
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 042D1810AA;
	Wed, 23 Dec 2026 21:50:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMvEY3JRbs2d; Wed, 23 Dec 2026 21:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 413CB80F72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062645;
	b=p6ETrzOlsD9tpBa/8xFTTq3EQlM45XDNeshco3gMT0ypLMHRDDM7TGxLFCdR/n3J0TNk
	 61G97Mj5U9aZ2maeYzvZW+3BrwPjtakFLwOr8qTqulg6BDx9wd9pou3apu4GuyZYyEyIU
	 STy54JolsLL6yIlxKLhepJalOeNnlhfe+tpr2fCFtWP5gHKLvHfC7I+Bu4DfWrwXbnxLB
	 ED0wUzeVfOkDphjsel6/gbVP5uFIkJOLE5JnrxvbV56sxCCSfc7N2NCTeHDNTohoYsSLF
	 00QI2zSWHd3Buu7C6p23EE7f3Z+eaI7KE4zkXN6wK2BCpBPtdLGMjzaFAeCLUv0bCyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=h0eibvXuSIXcQsdo7TCrAK02UW8GBGfjO9Odnym83kQ=;
	b=D412U1h3EOtJyZ1V/Zt3kg0Xgfee8ImV5Ij/lzfCnAyBguAdY4eDE1L/5tRvCcprAFQa
	 zICtHQHItEDGzNJoaoLbaHaVUOAwBfX7fqKhT1heolQkizGyjxsBz7SGTqmU+2YVBiYlU
	 IzcuXfGm+xGL2c+ZHxOUlhGsBNV/oaNDoCvLrS5OXikWbnyGhM97a0Oc7Tirv5X1nOhiE
	 Uiho7mD7vI1pfPZb1pxNQuzSYgFFgVgg/COvoRW4g/7eVfb9ccEuL8wOfyBOZvAh716T8
	 8N5f+SUZBMgwtlto/LhgJ5+xdHA+v8JSEyzgY+qL0iJyB7hcAJAH9WRIBxeHkrByVvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=So7Ai86R;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062645;
	bh=h0eibvXuSIXcQsdo7TCrAK02UW8GBGfjO9Odnym83kQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F1y7AOTe5Zo2LCan/cHrb6hZ/Rbd06Kt1S0iHg3Xfs7sSvxCKM7hgqvDwx0qwVo/o
	 vnI12Q6lCWf929I5e8SwMGtT29fxcQkn7m042TcaqN+Mk0Sw9gAlO+WTB4rahTlsjV
	 f4s8mZlcpQm2TCfbxA93kynm1PKJDG3XldltjUQ4NnGUm7F9+8ixDtcum1VI/uY1o7
	 T/WD4EHoW6skxHp2EAYgPAMSjrBKx8nn3L8knezqw2TWEvUe8lKPlT3honzjHBZhTw
	 CPqdvm7jUW4bNCGCTp51grAFKpQdm7UzioCe6cePruzUDJLYHJP1VrGEWSgEJUx0d6
	 jdKo74LlnK8ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 413CB80F72;
	Wed, 23 Dec 2026 21:50:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E16611A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC6F7810BF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fJ8Dvz1C0CAT for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:50:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EBB3E810A2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=So7Ai86R
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBB3E810A2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:50:39 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUEHxpecmkTaPgUEJxQkVc; Wed, 23 Dec 2026 22:50:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062639; bh=neReud86G2ylVykcOaRzHwYqJTvRBfwE16PnxbfAc/A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=So7Ai86RHxC5vF0KPb3gn+RQkI4It1bOvD+nJ6kwWg2Radar/0UHmP0uRXcWfL+Rh
 nHyzhUS+2mmh87jQer6xQ/nr0qevgJV8DrMCeBjO8Zfb6LxMwHL+tbyHL5nC3m3wgo
 hDHF/VoDsIHTq1MRE1rSZDT+8PMBuki3uyarYtqWpLpOIqUFWF4ajUVLYhNdE3asAg
 LXWfB/NnDYBvS11c79thvNF98zPrwkWI8FRaI1Nh1ZJly/Fm2p/r3b19iuZPXmJUq3
 ZaeE1+D8GYjSWq2c9yMTKQdNBUccEJLIeRxNUsABZVJcrBOyHWfl2L3QlIzgUk5Hb2
 TRRFsfQht89Iw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <e5e3726c8667b4f1dd72f72a7071389ddfe76df5.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <e5e3726c8667b4f1dd72f72a7071389ddfe76df5.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806263956.1821916.15929283674265747824@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:50:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK+32S0c8lVwawQgeBoOSnXkNywh+nixJbUgAUHIwdIXE3PZR40S0+WFhtPajpiMbNnt0rFI4w2WG7acKkjqhIjbYyz8eKuMkuRwxeH2/X24EDch6xnT
 XHJlynvJdcrJjxuPLj91UkebfY8b1FvOXeDoFRTpBz3EMRFrfEkp3nbO+tu0cN1DlVeKjZroMXY+siUlw7GJkk6qtc7L+ergLe3Q3Emy3xLne8kCr7Z1sV41
 w18DB37trnax5cNSC6dMVEDeJbjHncZVQ8SaOTCW4ZI=
Subject: Re: [Buildroot] [PATCH 04/29 v2] package/liberation: ensure at
 least one typeface is installed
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +	select BR2_PACKAGE_LIBERATION_MONO if !BR2_PACKAGE_LIBERATION_HAS_FONT

With all three typefaces disabled, olddefconfig restored Mono and the
package installed the four LiberationMono TTF files. I also tried a
Sans-only configuration and confirmed that Mono stayed disabled.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
