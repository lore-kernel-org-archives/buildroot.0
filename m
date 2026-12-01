Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3D5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 11:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RYnOQtiw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 617D780F85;
	Tue,  1 Dec 2026 11:20:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xIYNcYri_qNq; Tue,  1 Dec 2026 11:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 816B480F37
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796124040;
	b=aUuu2uMy31lg1m6U33W0eMbahYhTI5TCjTPzvyJXzB4Fcunbs2KUbQ+/XsEW+UDhiYMv
	 KraozxrK+K1JAAjBRbeRDhKO0kKwLDpl8dBK9ryd6wZ3N/5gQWqnduoZsGs/MWIGsxRFu
	 UTmdXL3qjTwRF6wI9TDf8qYNz/Y8Srh2qTXdygWpr/fzYNE+/NJleJu0ElalKNls8gz0g
	 EPKHIdWsOr9e5JdgQj2vjVjzEyZmneBxcZ01oxB5ybbrsruLth82aqwLVWzAwaqCt/7R5
	 mIE/L91WwMl4KI2BND0fG9N5XNwRcNeXkTjBY3Vew7OMbmzt15VD6fhOz0csNiWFT2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796124040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=BSwvvXav6mNmqWLxDkQlgHzIQt7Hlh3S79BOEfOb8jk=;
	b=gR4+G4Mb6hQRSotigha2v9XKuYquYdXtktsEW2s+Fh8meyybZtGOpdjKG9IFP31WqfSz
	 QMf8CbvEb7JhQaIXylF67DTwcP6wntmpIOZPC2xxEyy7WkhynApOS92SNgP0M/jLdi8Al
	 7Xay9FVOhBlHl8aC/xZAKBDva6EqyMFpr1VrqyIGeK8tuz0c3LOB/ketKy63CgDr6lTG+
	 OZ2jlSu8xFaQDQku8kP8TtHoEHH4qfF9TB/gMoTUkX3rJSr+4pzRJ82JbVUKdxaAkeiNG
	 Oosd2aChnWX25/aJZ9P8mt0WZZO6mr3QJMwXEsk8vq6lsDayVbST5Ex87yfCHiTVltQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796124040;
	bh=BSwvvXav6mNmqWLxDkQlgHzIQt7Hlh3S79BOEfOb8jk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=RYnOQtiw0jd9uMLxkfX0Zukx1Bk4btKtN+TDG0RwG3A/BtEgoEfqPyqWxCFQ5rrSH
	 on+OVL39zXxz/gLiWiGq/cu/oV0PqkzCmSt5diRVwb4uqLzfvaUfXVzY58/qcfGIM3
	 cf91y08d7umiD1Q8QUJf6e4VBi8l7+cE/slRjiMpDlTp0doSRfJJ19aiXVNq2lMicX
	 AAbUMo/RoIjhiBagfvQn2HoMwhkWuRAX8DFrfZw7VS+hpLxmFzlRnR6D+cLMY7b1W2
	 y/ipO/j54sVfiDrZGfs5c/zoyF/KFNAa1o3PYiNCOgCb7q1mkBdDONdfAxZhuEYtNL
	 CsbhgJlWiF+pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 816B480F37;
	Tue,  1 Dec 2026 11:20:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E17CA0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:20:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3A26607DC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id siBDSoAVMBwa for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 11:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C00460762
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C00460762
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 11:20:37 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id E2A0B5FFB4;
 Tue,  1 Dec 2026 12:20:34 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 12:20:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 12:20:34 +0100
To: Bert Outtier <outtierbert@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201084521.908569-1-outtierbert@gmail.com>
References: <20261201055210.777272-1-outtierbert@gmail.com>
 <20261201084521.908569-1-outtierbert@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <2c1678f1de3a2fab02e33e1d48a1d417@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v5] configs/phyxbe_tess: new defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 09:45, Bert Outtier wrote:
> Add support for the Phyx Tess board, an Adafruit Feather compatible
> board built around the Allwinner T113-S3 (2x Cortex-A7, 128 MB DDR3
> in package), with:
> - USB-C connector (USB device, FEL)
> - microSD card connector on SDC0
> - ESP32-C3 WiFi/BLE co-processor (SPI0 for WiFi with esp-hosted,
>   UART2 for BLE HCI)
> - MIPI DSI display connector
> - Adafruit Feather headers (UART5, SPI1, I2C3, GPIO, ADC)
> - USB1 host and UART3 console on extra header pins
> - Li-ion charger as a gpio-charger power supply: its status, and its
>   charge current, about 450 mA or about 1.2 A (PG13)
> 
> The board has no upstream device tree yet: it is shared between Linux
> and U-Boot (BR2_TARGET_UBOOT_CUSTOM_DTS_PATH). U-Boot uses the
> mangopi_mq_r defconfig (same SoC and DRAM) with a fragment for the
> device tree.
> 
> The kernel gets the gpio-charger driver from a fragment, and the 
> command
> line net.ifnames=0: esp-hosted reports the MAC address of the ESP32-C3
> as permanent, so eudev would rename wlan0. The ESP32-C3 comes up a few
> seconds after the network is started, so ifup waits for wlan0.
> 
> Signed-off-by: Bert Outtier <outtierbert@gmail.com>

Applied to branch next, thanks for the updates.

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
