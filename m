Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211A2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nQpdbEWK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Oi841+Tc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1156406DF;
	Sat, 26 Dec 2026 15:47:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bI94qebPlpqF; Sat, 26 Dec 2026 15:47:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0E13440A80
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300034;
	b=s5LJnUDznYobKaLgUufo6bgOO02612+NOq+KFLiewvioLA3nRBLCvAbYegagHI7HcQqK
	 xGJyL3UWoUOKLoukELqMKfJytJFwJ9xP3CFsQPAJ8u5Gm04rJm+zDtI0xQrA4mqy8uB0X
	 msXaq3eEz3fxLYnE86MN3maNtUoz/hmadPDRA8l1FGQEYScKIiifyGg0Ahek/PQvGiKhY
	 S6QsDh9Ug0anyg4HeTmiOTA9/T8t0iBcQcJkuswM1b3+bdWihMXrZrgNtCkBibW7dMgNS
	 RcxoFuUXmTVIRIpu6w0T0Ell71UDjdCAGNfYFxEl2tz/1jd9NBgqcLrSkcvXg7FbPjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=m47dwFYrMt1OiQ8L/Xq6yIR09hIfcvWy5KY61eDNkT0=;
	b=hlLIT0q2rOvsLS3Bkbbbu/ittA4Z6L7PLuqv6y2H6YEt2RC4fFwkv9h2t9nNRbnc65Sx
	 2DxblJB5inzh50y4sgHcAakJWeIa56DI6RWSSxnTwhMB5AnjQFJ5ofgAPnDMBEhRmVIeH
	 iV9U5x+S4nK71xqQFlUbrqZ1M6t7r2x0uO1pt+M32cLhQhfHGuPL4Hi0cIgwpyXdoKR8q
	 bOIxxWc9oHDmarg1xwRc4ny+hiY/ZOxQRHfjdMkE7147aHOmt3LWSfs2OPXR1BHtuDU01
	 nUgOwaCcLNw0bgqwmO62SF0q9aDm5Nkp9GGD2RNMdqPO2bLtWrHBgKGDGbkFVZVR3Bg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300034;
	bh=m47dwFYrMt1OiQ8L/Xq6yIR09hIfcvWy5KY61eDNkT0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nQpdbEWKuAEJwj6Xk52f2Z/AqQJuDT3PCcCIibPW8f30l/C7LfWk20LTWhISpOzeY
	 ynWT8RXpotptHlfQiNgLbxRBJIS+TvyAvRh66pHmEEXE6nK8FLiOAxPotP+0YnuJdm
	 BzRcFzTQY+tAuDFW7zWno95A9TtOU7kAEVagkvZ7y2m4ClO1grSCKjYpLgXBGSFE8Y
	 j45mTD0CRQ2V+zwCR/gl/6TkY6IcRl1n5Nz9nyYy/vf+yTmRsv0XuzIOgcgGK1imJ3
	 LpGife3eCu5Wj70o9404Hgg/t9eORrzo0urqiF2V9DPE4QDzNKDMNmYFItBJUajyTS
	 RBc9FdphtvQ5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E13440A80;
	Sat, 26 Dec 2026 15:47:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3888975
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2A94260644
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVn87x8_AFa0 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A2D560628
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Oi841+Tc
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5A2D560628
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTz6x8DS2ct6mhTz9xIaB1; Sat, 26 Dec 2026 16:47:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300028; bh=25d12L7WA7bdEDqS9N072lP9pBAX+sPCXbi3M6A3O4g=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Oi841+Tc+mx6zOCExCMQxTaEXkMginZbEbqxvUUE09JHkVlbqy2CwkfJAw7nz6vDD
 vY/LLJPmYngg+ZmlhbbEEP0JjtyJxT1Pq/U96rMftM6/cZ4wvqOMbOdku2JXH1F4TJ
 6ZoqwDp4ZBSMEe839/cBWTpE5Ylx23HRuXHPULXztPndegvsWk5RVvpkYAiJhiU+3b
 3o7jc+OnXkYA5acxuU/imL+wxZw1tdB5D9l1T4S9bvsf/eGsuzFNUwuXt0ims0aMce
 dClQVuC+IOcjMdF+mYie5qOHFXi3XN7yNqhTmaGgmeUs3rEu1vtlkHvLREwownHrhO
 g9B7CTdfJhpow==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: azhovan@outlook.com
Cc: buildroot@buildroot.org
In-Reply-To: =?utf-8?q?=3CAS4P250MB0797F8009F9D90FAE3B1971BB9792=40AS4P250MB?=
 =?utf-8?q?0797=2EEURP250=2EPROD=2EOUTLOOK=2ECOM=3E?=
References: =?utf-8?q?=3CAS4P250MB0797F8009F9D90FAE3B1971BB9792=40AS4P250MB0?=
 =?utf-8?q?797=2EEURP250=2EPROD=2EOUTLOOK=2ECOM=3E?=
Date: Sat, 26 Dec 2026 16:47:07 +0100
Message-ID: <179830002796.3125045.11663456715075491513@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfO+QNBQLu+usUG1Bu8bL1k0ovstBNyx3MO9pO73YlyQROKI6jYpK74MlrH7cqiHeFQ0ZYNXzAvgrRmI/uuVOwuR7pmWcriqDBwoEUTzhCmIRBucjNrVm
 LE5UzfKWXQx23kRz5OhxMo3sHAFquzpgk2ENsTjoImXU/WuvEgnF5XkPKPAeoVnfPJ2oZCyFGKgdPY4U1rmyTGsMRycT/Zogxuwb+pTyYWTjYU+nyW0qC2i2
 nfrZPjRWHBQoKM8yD66LTTKSBf/o7sw8oNls+8xH4I8=
Subject: Re: [Buildroot] [PATCH] support/testing: test wget resume past 2 GiB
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

Hi Jabar,

> +        offset = 2**31 + 1

I ran TestWget on 32-bit ARM under QEMU. The server returned 206, the
resumed file was 2147483666 bytes and the last 17 bytes matched
file.txt. The sparse prefix makes this practical without transferring 2
GiB.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
