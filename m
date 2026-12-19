Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9945A606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=glwG4yWQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBA4QfsM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 628E440CDB;
	Sat, 19 Dec 2026 16:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c3IWDm-imwML; Sat, 19 Dec 2026 16:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8655340C87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797699209;
	b=INBFCSjbCoTwKj9zUSdu0eaNizheDmgLmkNDyvuCLGedPQ+kvPTCNt/dJ+KkDu39cWgg
	 8AlwHdkC/jFxMyZY8ZycYBPS3Lm3fgIIwmDL1h0VJKsYA6zafe0lEU+lpcZxQzighSGu/
	 eM+ruPcSyhvX1SYlNsQxzg75gWfpElXegqsfqLC/qwj/VASbacFGxXOm6Lx9ivRKFW64d
	 EPt9XkwJgMTRemRakrS+BHMsO4G3FXZcFQBcfWQBP+hJrOlGxpMS/VoYyBRz2KzmW07xV
	 13fy9a3FLXW1jBmmRLy8un6HCKqReGzxDYQ1m61NtTjE8RX6YK/CC82vhEAFRV/iTOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797699209;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=okbfJE5LfP+kuMFHQwhKwoN4kFkbhXToHVArwEynxlg=;
	b=SiXmYSxK/n1aKnG6uX/+ZyDRlrt4F/wNgNc6Wsrc/XA27hu+tJLCVO58o+P7eIWr3ZLf
	 8aiQR/Hkmq+Cx8yGhs5moTkD7PyCBFxpGEJe0tT1sdlPFLGHABNQ3wutQlTvumFBUBDIr
	 YMmlYOLFgbTSnfyuTBjFiDHSyxE8WDtiP/BhlDA909a970vQB7gTMVdmJJMLLyjJesfK8
	 Qy4/ObgusCsgm9Ar5UK6rsZUYiGE/sS0ek/C/RyGTp3app/CMCu1wY1CY0q0zA/2KS2yh
	 STSFG5gQ5VJccnH1coff4lmgqLq3c6ZOrHKgXt97xUoEc298G3X1E+DsF37N2woGYgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797699209;
	bh=okbfJE5LfP+kuMFHQwhKwoN4kFkbhXToHVArwEynxlg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=glwG4yWQvp3f2cLW3nRbWfu/N2y7a4O93hnsHPAWMpoomVlfcjKD1eHx8wDLmqXeR
	 0E7FO8EK90jSuw5vL3xfDNOlQs+A8oLILMbGY19VFKjJSoGbwMEV63/f7zV8HUqryn
	 UwqGjH7+nthzv0NM6fmbxfJ2JTpJxYpqxEQ7vfD3MOoXHvB6aMXHy4i4vn3hQ3Eny6
	 f/LYWlxl47FNewp/FbuvASxL3+oNL+tJlA+oVVfge1yRLht1nx4RbmbdG1Jku7pror
	 ehs16QmKvdM89GRQvYA93QC237g0wfHZO64jSUUDvN1Waoo89Kt3Y8jPwUZOU8ERFf
	 JgHaIVvNHCWcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8655340C87;
	Sat, 19 Dec 2026 16:53:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2940AE4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 18760821CB
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id agoLdrmrE1_p for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 16:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E919F81F1D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12c; helo=mail-lf1-x12c.google.com;
 envelope-from=anykey196@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mBA4QfsM
Received: from mail-lf1-x12c.google.com (mail-lf1-x12c.google.com
 [IPv6:2a00:1450:4864:20::12c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E919F81F1D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 16:53:26 +0000 (UTC)
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5c56dc85115so1415889e87.0
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 08:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797699204; x=1798304004; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PirDHmS4+cURLJuBd3LnamV2WaXLrffrQWMZbdCLvU0=;
 b=mBA4QfsMLEhvHKfMRk888WJTyFOqgmcziI1YSzClSJ1MrqGXH7NBlt/8KzfYcxykI+
 jpPukaXcrJyK+hwhSpgoWjn8/EtfVtQ2vjQ3jbKRqF/CfsCW5ZbevRonPakPDxTHo8QS
 xW42mZzyfwQJKzqXk/C1yfe4vyO7rzWxJ7/2if5zlbJMVIaBB9+hhZcwh5efv1ixD8V+
 FCL3/ZiAKPUpvIGeKN0y+o3YK5Z0cdMlkdwVPRRMLvkgWRjZJrtIShLDbZ75ZsJopVk7
 /1OhHrpjiwH7l9na5MqIyha+hODwpabZyCNF6W5dHGzq4ulh9w6Ex7oEcreBvPTDMVvO
 gB/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797699204; x=1798304004;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PirDHmS4+cURLJuBd3LnamV2WaXLrffrQWMZbdCLvU0=;
 b=1TyDfniCkPno3lKLJriF4ND5yiwg8FguYCar2l/Nk7z6afbrIHpnD/r/VU/ca5P5L3
 cLE1chliA5Bx2S8bbp7UyknY1CLSW1SAHpBm/uhTbcZHskd+NoVqZfY2WeJAFZc5t1ij
 i2oOAU+Q4L2Y3u2CxS8LVOTK6DMBF0SLpK51iyh97KRAn0vY/QQMQr+26efOsl1eEkmj
 QVa3D8QpbR6mF24OKELG9qPZv3aGgGdoTqxFdE069s15ZBAzfpE6ik79tAqnTmkAlwes
 gAVLTbNLA/XHECneTYSfDZiTa+zeCqxdTar6lB2RvLw0d0/T7LQ5fK4zwhyfYwQTJu2r
 yFxQ==
X-Gm-Message-State: AB4q+uHh9KK1Q7UlEhKecfchMtwWE/8svM0sy0IOAYXHW9EPtRamzzIx
 RfAPp3whz5iq9WCvY1xdbbPTVxEf5qquzyXUN63pRAl2jkGZFkQe8f+Z51UzGw==
X-Gm-Gg: AZFdTZefm6vuRS5mNXs2Chu4xbsgUtNnc13/lxUtZGTQxYYim1/t3la05oKsaS9fexF
 //gWQodXusLKVLgkeY0CWV9CDES0KaM7VyPBBZW7n0CRKJ2pAz7/lom2xh5WMbUEnGSYG3ynuyS
 3XcNyHBYuY0SG5k9jUJiUIrymCxfy/6CL0klc/OENoGDLuoZBlxtYUFjMhcyA6WzLBpqDcA08GY
 KNKIGKAW1D0Xr1EbhLVD/26/5A4RsEBMq3z1jsxSUiXHKaNk7bT+dnAfVjRernmmv+AOYhg4cox
 JYJsddJmlOTV5fHEktForb8bIfU4YWVtwWd/KJJkQ9qBiFsG4Js49n7j2UagQV/OrdXOxhe2c6G
 t2esZSoLlgOEOQop/mIxJeZQmXxCRnNWqHfCfBMZ2z8AgUzYgmApRfEWESEJ6viw/ogoLnc9WkT
 7rMSBtSRsCASO2HC9xh++x+U44NIBqxef3+e4zXhsZUQxTzb9G1CZiScyMpa7nJ9/DSummLojJo
 vHs1FsP8kLRRXEvz6Jl3FMuzt8TVyN6NZXkvRPDNleWVeHBhPILmIPoa9GjbehjYoAqzJJiQ0NL
 49bBruVW4ijuX6546kYpMUnu+kiGdoP8hHNdpK8b/u3bTDdK4mEsjQ2EWA==
X-Received: by 2002:a05:6512:b96:b0:5c3:549d:7cd4 with SMTP id
 2adb3069b0e04-5c579818753mr683794e87.24.1797699204140; 
 Sat, 19 Dec 2026 08:53:24 -0800 (PST)
Received: from soyom4plus.local ([188.226.104.175])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea09de1sm451364e87.61.2026.12.19.08.53.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 08:53:22 -0800 (PST)
From: Vladimir Savelev <anykey196@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 21:53:12 +0500
Message-ID: <20261219165312.2490905-4-anykey196@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219165312.2490905-1-anykey196@gmail.com>
References: <20261219165312.2490905-1-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/3] configs/orangepi_zero2w: enable DHCP on
 Ethernet
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Vladimir Savelev <anykey196@gmail.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the Ethernet expansion board is supported, configure eth0
through DHCP at boot. This matches the orangepi_zero3 defconfig.

Signed-off-by: Vladimir Savelev <anykey196@gmail.com>
---
 configs/orangepi_zero2w_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/orangepi_zero2w_defconfig b/configs/orangepi_zero2w_defconfig
index 4a28540a48..8dc752da73 100644
--- a/configs/orangepi_zero2w_defconfig
+++ b/configs/orangepi_zero2w_defconfig
@@ -5,6 +5,7 @@ BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero2W"
 BR2_TARGET_GENERIC_HOSTNAME="orangepi-zero2w"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP="eth0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
