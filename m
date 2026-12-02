Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF7606A32A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 16:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XTPmXo3d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 252D5407D8;
	Wed,  2 Dec 2026 16:32:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I5bMF0_a8gAG; Wed,  2 Dec 2026 16:32:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 407BE40781
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796229120;
	b=RUbWUmzECZH2t66yH4Y/lDGNfvAhQVIZYgCKnnaaAO2SwzJcqVCwTxBVsuArCv48uimB
	 uWTy3yijE5g8lX+vTvn0fJPf+5gkPbVhIFvtt2/qBfr2IBxdW5P4WzQkaf88E/ePsAaLz
	 fotf5uS7C0Yg2GAKFmHiEN+Nm8JqlJXrlRaqus95cVjXH4OSqOA3USncrxEdjSMtQpccz
	 XJo2viCCJfUUIb3N12WGhuDzh2+Ov0aekDpixn4ecTh5w/qU2utoKO+H20LlpREz0AZJM
	 8AUgFbxPjKDkeBJ7KBoNiFReKF575yw2IJzYSPtJXsM7JcYyyy09FSq/AkOF8jamePQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796229120;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=u+4bpWcmr8XTrFUPqdKVw/lV/cM3GMo44JXQClfM06I=;
	b=n2JrpH4DN8jW75K2xu9i8foVlIrHCtkIkeGJ8tVP4f+VRq9JIMgRiX+lcB6SwUnUspAA
	 ANWn4A/Y7VrLTsD6aeDsOObAxsve9n59chlMnNlKYg0XRcVa5OyGGiaq2SJvkkSIyBroV
	 xKmGYGEVeYs7C4sgu5Q/3/EHwibF7EdgOzKOCI/VuEOyorCkJBEWZGilb9i0/h+QQG1Le
	 RBKK8Xnm3qQ0Ei+gbdSdOb4YLmcUUPk9Hulz4uba1ZiFXC+9IfDmpdDlpkbubJ6TsQoKe
	 Re1XmUrJ7NcHsoMe/+6fGyZrGke1jFDgbslLwPLJtSJ2TUvrUQrJLXeCUOikigS8zdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796229120;
	bh=u+4bpWcmr8XTrFUPqdKVw/lV/cM3GMo44JXQClfM06I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XTPmXo3dxLTHjTbHXT9614wDINlPit582+SjH7UwyVcdwmzCfvtqmdcxTH6KETjBy
	 cywwi0uwf42NHFKHv6F09cnmxt0/72r2isa7Py9K+qVy8AVPnfSWIn6cQYuoOL9Q3u
	 4sFSCsPEa9z+32d7ObkEXQZ6vZfpC/2mb7idvaDawB4OWAihA7jBLR1HXbJMSg86lP
	 TqZptRoUVrlFXw6TqLSyGsqO1aCAkZtIAIZvesWNU4V/wOpqhhohkW0a5IYvQWDX5L
	 EnmAhNluu+6WZkG7Ju3hBOUWG4+bCtHjInZtjp5w6Z1PGnTnnF1xad9EffRxDo2uaq
	 ZBvOnHspvheig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 407BE40781;
	Wed,  2 Dec 2026 16:32:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF8A62BD
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:31:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B11B4607D4
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:31:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HPSABtzzaZcr for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 16:31:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90A2D606B6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90A2D606B6
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:31:55 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 716C02C81B35;
 Wed, 02 Dec 2026 17:31:53 +0100 (CET)
Message-ID: <db25b63f-b98b-4399-b83e-0307a63edc54@bubu1.eu>
Date: Wed, 2 Dec 2026 17:31:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: =?UTF-8?Q?Fl=C3=A1vio_Tapaj=C3=B3s?= <flavio.tapajos@newtesc.com.br>
References: <20261201020116.1873731-50-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201020116.1873731-50-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-sqlalchemy: bump to version
 2.1.9
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:00, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to master as a bugfix only release, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
