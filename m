Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A47D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gtDe4zZ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KisfGupf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5367360C05;
	Thu, 24 Dec 2026 07:42:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MjE4KiyMFjCK; Thu, 24 Dec 2026 07:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CDDDC60BBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098151;
	b=AXwGvZ5xI9EEBCx+B+VzLY7wX4/jTcR2gqxD5qhOf05IJ1/u8E/PinzwLe28EuNgtDcw
	 i/jyi/7K72m5qKdK7jZbT9upIEvl6Oeo6iGGVJzJq+3vONeaT9lkLYT5xM6AuOqByO2oD
	 ohnd4ttnVO4FHbXW0l0AX1qQ/DxT4sK8kCO5OwKlSvcV4TPOo5IhtJ4SrfnCNkAgTRqQk
	 LJPNrrLCxdMThxXdFpPDzXUhQY6FSZqtNNRg/9Uq9FM5MnXzcaQ0rac6OA2+4/piBIp44
	 f/q212X5IQfP0suh0nkUbpjFgrNcq7krtTAP8llwLIflFgug/zt2uZWNMvL7K4DG9bA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Enl2Ntg1hIQaLt1kSdsFhDvcLUsyv+zuqm8VBOf7oIM=;
	b=fo8Ed7hbRfE7a1Hmwz+c2PlQ8INg1px9yolvisMqlzXKXbttBUoLpl2sxFbTwcMxGFoZ
	 qSzeXDr9zO8xz9YwhMvBISnFh38JrCZvWbFPBu+KocIOAHrHLbQSA9yRLSnrHSy9t9aCf
	 viSitLiEfejFrPuVLln+ImfwOkCQvZw/qBxTqjspoqEpmmThC81q0bErOm796HZJ7pQcF
	 aZi/kryFusJiqbgy29D6e+Q63tLWRJdk4oFh20I8um2jjAvuPQsQynhQcbsISQtbWL9AS
	 iFaobGjKWryBHlIe+DvKHW8CvYZ7fo3khWW25Kq1j7Ruf+ECNw0wDGuucYG7sLFB37g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098151;
	bh=Enl2Ntg1hIQaLt1kSdsFhDvcLUsyv+zuqm8VBOf7oIM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gtDe4zZ12/vAcfvBtxiV4y2rRLsgwdRcQ7hBZn25kZg6yKPXNWibiVOutQ6iiHsnu
	 +8MWiMjDbGFJdT/jdpzHupQsNREji6EpYLmPxMTJY6HJRrWVVVpXGKbXQ3L1B4gzoN
	 ZWhJRaQWzmYaEYp++NGjyrBDM1el9p5Z+8w0IdnSZw0dN7Abe6q+/gceY8zMSFmnbQ
	 HHSyO66J9txoEoDf0ccZSPWX7d4TlwSqWk/WmoQkR1uwEjnkb9jsHCn2XURKcaWZcb
	 l2oxP1ScaVdQMAi9pKC0LyzBe+uOMtNaHIOZRcuIB3VfkabUxkmucs3hZbbabxK11f
	 0Lw13dhSO+elg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDDDC60BBD;
	Thu, 24 Dec 2026 07:42:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 878CB2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6DAB2809CA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rJbCxLIrDDoZ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 287AA8096A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KisfGupf
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 287AA8096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:25 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSyxJ2D1iOfWgdSzx6jc2; Thu, 24 Dec 2026 08:42:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098145; bh=tVKHEjWBTRVkJjCxZuk9qgTjY7I1Jt1hUfTX7ej1Fuw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KisfGupf1KH42pFRRESDfbEyEwFZAK+BXbPCT8AEAH4UEQtKdMCAuJAoOeNJV2s6k
 9vY2zmyiRHvOod8cKW5Oj5ek+yUCqmkS2Y6/petI/2Te3do/PlCaLeEWtLbKyloEHr
 qlLkWhncwbjU2HrJsiKDCQhKs7EAlHb9m7Hl5JPS2wKYFgPQFKj8j5WBOwbJk4uL99
 3iQWg897ARkrDFTyzdxB3hi5UCGtjfwewlqimjX/qMULJCGiLeR36v7iZ/DT2ruYrv
 4qap3+OwSBw5zi4j6TOyvSVp+6zd/vXjqFowzRr02Q/DJCcqfrSsL9w1ukf7LPpzgt
 AbLzH0ahHPsHg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Laurent Badel <laurentbadel@eaton.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240206125833.10103-1-laurentbadel@eaton.com>
References: <20240206125833.10103-1-laurentbadel@eaton.com>
Message-ID: <179809814576.598798.13215907613634353160@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB6C2uGC0o6i55hdQ9twZgw4p2JDxVKzdYPmpunYOnWmfcMcfCSXbreSrz8ZqTRZlUAF7IHikMBelqj3jRO9wInluAadfcqJ8qY0aoSyySzGxi6CmoZ8
 P8fhmxAzgqn4zSXIhtfwwm4EaD+xLfBMwod+YOTSpStJjpdj8Y1e1nFaDHiIBm2U0E6+f7jYgS4cMAlqy8+xx36VbFewPIEhtzmAV3MqGYaoTiS+O8uL/mZA
 YkqS719fAlWa+2fiHpn/lRksE4qZ1Sohh1xV85P5UiI=
Subject: Re: [Buildroot] [PATCH V2] boot/mxs-bootlets: add support for
 zImage with appended DTB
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

Hi Laurent,

> +	MXS_BOOTLETS_BOOTSTREAM_EXTS = $(foreach dts_name,$(LINUX_DTS_NAME),.$(strip $(dts_name)).sb)

I tried freescale/mxs/imx28-evk as the DTS name. The recipe expanded the
output suffix to .freescale/mxs/imx28-evk.sb and the input to
zImage.freescale/mxs/imx28-evk. On master LINUX_APPEND_DTB strips the
directory and writes zImage.imx28-evk. Please use $(notdir ...) when
deriving the suffixes and test a list with two vendor-qualified names.
utils/check-package also reports whitespace and indentation issues.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
