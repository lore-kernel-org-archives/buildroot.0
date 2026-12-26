Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FA606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jzunEEHd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T+hETvgD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 982A240549;
	Sat, 26 Dec 2026 14:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jo2daC0mNEYQ; Sat, 26 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C605640583
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293856;
	b=skUY6E+osCUDi3IGroOA1NJyj1nAwoUk0h9yoSKSp5K5QZ9xY06jf/ovu366he4XDnB1
	 vRoiZbc7fS21/17RPQStTKWC5UF3an2CvZleCj7BsaOOYGihV/Pn63pa/KzkeNSsSgJiN
	 9xLq0HUU4l3CtKEp4W/ej8EQFAmBqyx+Z2EVFEN381z0MsfpffVGmTc1LOCnfSYmOmfV7
	 HZivNdmqvxyoqZ0SKYA6hs461KvThvQkekchhD2kG+rswBXnlSOOA1T/6t34fGsdGLMHL
	 TLOymSK7Gg/Slx6zCOJDWxFTU/s2o4L+S38cBwj7g67FS7LHbmcCGlsTA0Hzsd3q8ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=x2qqBiWmhVmRNlvfljq/VwOylio2ydB8b4a1dN12Geo=;
	b=UeXuoBCphZhAH6FRQsV2SujEieRyr0zE5y1pcQ03X4bWXkErkIMiH9K9I6y3GiToQHas
	 UB/GMIjn3FyyB/FI85oku4HkcItZNk7b/hSNmf4ELI2OFTeclp0rEqfVMrUMdfnyyXBYv
	 aK4J0xv/Ef4cS0aSRpecpuZCfZScpOo20MevqbK1/WyCFtPkyboCOd+gGyCmX2HLDuEnm
	 D1LUyI+ti2rJDz8X5M/PeBNcgD6tu04nGtojAMwXjOJuvIOMLV7kWDOTUQkoNamM6kHve
	 6nYrCC3MqeWoxDSOSEk0YSPkSIB3B0KrHbXUmK1GfIiTsRNvH4i4KSwOSPCVyeqUM2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293856;
	bh=x2qqBiWmhVmRNlvfljq/VwOylio2ydB8b4a1dN12Geo=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jzunEEHdyKBml3H3RkV5saxrZxQE7mradVOvlx2hIGpT4nR4/tPXOLGjbeQ1M4a1m
	 HU2N1Q3AMaeJYidcado5oG+uxalQhTzb4BcNz7X7TbuLPR34kUveXiU6Z1Kem+TFtB
	 aCBttyKBrT8HosFWlgIbpWULjOLkP+6sxWxdBsWzhlZx7S2/GhyGN1A74R9EqYlXRY
	 yGQ67dVDm4PbfNgMc7TDS0GVwrIARGZePVWpD+nH7vn7gSucHMpwkX3aF3rWJO0wTZ
	 CipFDSQraHW+2D4wMZXMxYVy5J6NkOE5PVCnM7XWB1iEZoyRbIw7RwHtrnNsIafUbn
	 ZCIAV643F9ZtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C605640583;
	Sat, 26 Dec 2026 14:04:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 06AA62F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD02540082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xynb_G8J9bQe for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D308F400BD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T+hETvgD
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D308F400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNSxFUJXbYILhSNUxh29d; Sat, 26 Dec 2026 15:04:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293848; bh=+TmdLlM9eIRdAnh/05C6Tsm/N3gGbcPzumYwSHETxhs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=T+hETvgDWe/6EBx74BrT156wWlJCydRxqmKHmM4IZgN2fPe/T56VT3zvLGaVmN3bY
 ki/sReMFKM5XjG3Ns4uVK7dldCCFP9Je7rzARdfPGB0yslXIQXZdWCUwqsVnTvj//d
 nR/l7r7fQKT8AuOgUOKuJCSlYRedTDhksWQBqXxZx+lv5o2seXdtc5Ia8LJGEysRF3
 GCxa2MNBP9q0alFhzt6Ghy3nXCoEhlYOfILK/jRPKH/KxPghmCvwV5IMlM6DeVOQ+z
 deDY8vCHC10idVoRv2J0SHHAJqqCLujX0VlZQYYKdFVC/9NfSUlWwH/mHNVeJ3G60H
 7Z4qx/gGIo7Xw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, paul.louvel@bootlin.com
In-Reply-To: <20261106143409.2581133-2-angelo.compagnucci@gmail.com>
References: <20260605111256.107837-1-paul.louvel@bootlin.com>
 <20261106143409.2581133-1-angelo.compagnucci@gmail.com>
 <20261106143409.2581133-2-angelo.compagnucci@gmail.com>
Message-ID: <179829384877.2885404.17619903965633240020@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKQO8vBqykCwb75QACAZ0DKvpu0QkDsJUIli20NgfUsiSySaE6vD4VQjviCUHORKhj9FZ0yZZGPj80nYa0P9MXXrXVDFa//enNt4pSjCud9TLnlKPB6Z
 51Vuxi1J+auZYTOTN7dwM8kf+mxWOzKWlAo1hUw/eglhNbF/ZsnD82AFdI3DSO7DdHChLbuxXwfSz/JesVbbl+m4RYILF8mNQ718O+puoohcMIWYSGVYvtTi
 5ikVNF0dC0jjsSd8DxbIyf9wky/J5BFfDZzzevEtpK6r2pkK9oaP6hqfo8Cq0c2loPCOes3FByalNDARD31BdA==
Subject: Re: [Buildroot] [PATCH v2 2/2] package/qt5/qt5webkit: fix
 QMake-generated artifacts location and content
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

Hi Angelo, hi Paul,

> +		--prefix $(STAGING_DIR)/usr

I checked the install behaviour with a small CMake project. With
DESTDIR the absolute mkspecs path ended up under staging. With
--prefix the relative header followed the prefix and both installs
used the same host .pri file, as intended.

One detail for the two comments above the install commands. I'd use
the same wording for both

    # Keep the absolute host mkspecs path intact. DESTDIR would
    # prepend the target or staging directory to it.

Did you also build qt-webkit-kiosk with the relocated SDK? That's
where a build-time path left in a .pri file would show up.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
