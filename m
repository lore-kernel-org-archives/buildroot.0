Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0699F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 04:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cT+q5L1/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gc/Bkqp+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1951607C5;
	Tue, 22 Dec 2026 04:35:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TYEgK9fCWcpX; Tue, 22 Dec 2026 04:35:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 28249607DC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797914155;
	b=kvNzJWBAcZI7TDvkhjRkCByEAIr+kzZ/EgLKfHF/DlsYC4We0eDI169+ll+nXfzvh5YP
	 BS+QEV9xcChIonO37OGpyPrupB8huLXXe4tKwnonpDcy8JuoIh1tz/tMaBIVc5TkabSzc
	 yFukBEg2bggdkplHJQjXtAGwOsJWZvlu4f1QgXszsmjqJjU22PsQUgrVSx3vWjgBkNu9C
	 HSHXqtkxvki51K5yNiHyzM7JV5koVI2gFHgIWvg7HJEuGFrWPJT8QxNI57F65trwJcbE5
	 C5scbaZJfT8HhUSR0n3Whom6LWpD0jCOZOqyIeVrty3g9VC2hSeDkFNfwQGBg7nrjag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797914155;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sCIRYQLOulNSifnb10DtcwBEoAGwNfoD76L2TNpn2zg=;
	b=AXThbncdcNbPaALEylfwhI43I/2MLP/j7eyxxhKOR4Mlz98gvD4G9WpYvLwzr8bzfi3h
	 0PNgZoo646aLZQmWeZJGBcGvCtl/mRvg3joglvD6Px24yRXPXCRVexKiaGD6pAa2UygBu
	 CqoTyPpbLJ+YfaIg+WGtVMJQ3X4qvLnbqOuXQ1O1bjnGqPzfGx96RStPKz71MNm4bWs6W
	 guWXgGSVjAsXuCogdThfHR4fwm+K1GcMmXYbILuD6yQuJkz6OP6xkktBU2tG1iMlDzXQq
	 WlRzQlFzHWu7FujXTcC1hxaziHvp2f8OQDPuCPX8BgOnx2NhQ+7rVa8JTrlQq6Lnu5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gc/Bkqp+";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797914155;
	bh=sCIRYQLOulNSifnb10DtcwBEoAGwNfoD76L2TNpn2zg=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cT+q5L1/gLwYFSQsLJFfSGZ1wcvd4gpE4u1Ts5bzHmf4rypgreID12R67Ywnpmo4Q
	 WCZblEX66wi4BFCTj/2zALKwQJg6bcVruZSHHKkEsSr6HKJXjBRreN5lI+iSn4MS1B
	 ///i83M5+CcGXbPdiFZZZUYO++pfM6aWisc2yi9+6/3+bbX2/W3h2O+cfVpvkTZAwB
	 RCQmZg9f6RpWVH28DHFQRMgk2sMn0MQpsmya7z9glW28vMLzqiLDIAynAPfsA389l5
	 SUSIwHLlrStbV01rLInK/pb2p8cHAPAuG0FmNkcuuiHP1MXB+6vuKS8zvkMZZo0z4f
	 X0oxZQfvhru7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28249607DC;
	Tue, 22 Dec 2026 04:35:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56D72EC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 04:35:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 49014607BE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 04:35:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V6ZklX_xL1bd for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 04:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DC8360727
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gc/Bkqp+
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7DC8360727
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 04:35:50 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso138471f8f.3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797914149; x=1798518949; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GQ48jkXAGkPDjphNx49BViNk7rFNJnm6p95O7ib9hlA=;
 b=gc/Bkqp+h7iCia97vGX9AHfUeIQnUYShMxbbDT3an2Xzp6smm5Ca4jjHQ4teXbklRH
 Jya+ITjg5VmKPnEvtTJzescsat6buZjnYquaw62Z9f1eBwtEYao6FE4Hp0eEvkh/4hUW
 II8yYwhN9OvXwVxhz0LG4OSetYZEMSaKj+bRTgU47SSrsVGMCQKSiNml1Vi+IyeCv11Y
 jSn+vjnR+6YoaPC/zUXYkIQ4NWrc/M2x/D5nqII1gWQgNVOmbhWlDiQj31CY0RnqGLF7
 i6q6LwKXSuveaTMhRKZOKpNSlhQ1eg92gtVgP4SCDTu+0A17fk2STi2KQiyhLSjM9oyU
 tMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797914149; x=1798518949;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=GQ48jkXAGkPDjphNx49BViNk7rFNJnm6p95O7ib9hlA=;
 b=bzilp8MT6h1uccjeqZqCQxVp/ongkgLtmN7sTcupi86FZvm8w/TRUZipuglpv7eCj9
 QlOthKCC/kMMcozlIoYKLO58x/LKlTbZ8LXDRZXoR4Sxir4zseJo5KbeoND2FmmGJUJw
 x9L6k7nh/WccCMduUfgNRjzKWCbPeY2lwsCIZEoviGxK2cBGS3s4W1YuD23KuQ7l0g44
 8rsJJUVVblZwCDftFtIMruoKK4ABSG1hFsaG/GhXXQMT+0Syw7RzsAsnhBhyBFTtMGJH
 xrNEV7bHqi/i3yX1m/AY0wpvTp2ZJFAC54lgGuele6KuhLqPbb0j7RTzGwI6SdnOKNhc
 0NTA==
X-Gm-Message-State: AB4q+uFB7hLsl7EFyqFUmcX50Qe4o0Qv5LP+FVugHQpkE867FqRmlbxQ
 VxXyfP3c0Gy/E0J3uUkPhMN3+iG6mdqpV30x74zo6jRh4HvP4fhmq1nLXu/UpNj7
X-Gm-Gg: AZFdTZfFPS5U1z6pH6I/M0wuSFcMVx/0xdtLQ6l8VxrkqoD50Kf6BRekpj4gupAtyQy
 EdbdGPW40YsfjCE2GMl5NzDmkJuin1zA30XAJXJeV6pYIhI+zWpu+6FiHj/HIAZgvoZdEV5xRQD
 +qRyFQ/dR8WsCNsHMmNetOieCXJ2QyfKxCsRL3u2GCgEaDdkwHbS7d8mTzlPnyWHwSvYR7R0cEm
 IKgvl3D/N53eDdrP5hNGIMZEBrHJqzWkJP49WjG/6l2Jo5eCAOiS7YTJpkDCOWqwb+/c7iHNhXx
 AXiNVd0X4L1HPzakBoCMJTVBtj77CP8lH5NcnZ/GD9W7MfOrwehQM81EUDyhj8onfMprtNzQEQd
 6OYVbEZ8KBFN4PLZNVqI1rtweHbpyhRgWEDGr/bCwBIHUQqsiCGeqG+PLhWKxXB4UJJ/aXHa9qU
 ZePzLZYeTJC40Hlaz893EEf8WqpJWmnUxtjmG3xLHf/lEX/nIRYNg5UeCmvefAOLSvb5gL3Hb+E
 y1dbpUAhCYRZ/BykvVeRsCuQudKVU7xI/aiER+9Z7z9Pb5tIJZDdWK9Isi06kAMw07b1tpkMtgV
 b5LRyaBtVCVMKar7b41WUL/XduHA9RtRZytfuyCwKUtgUZTUtI2OGcE=
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id
 5b1f17b1804b1-4bdcf8b197emr11887755e9.20.1797914148901; 
 Mon, 21 Dec 2026 20:35:48 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm22725925e9.2.2026.12.21.20.35.48
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 20:35:48 -0800 (PST)
Message-ID: <6b29fe24.099cbdce.2f595f.f3b5@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Tue, 22 Dec 2026 04:35:48 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-21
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-21
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 10  | 18  |  0  | 28  |
  2026.08.x  |  2  |  6  |  0  |  8  |
  2026.11.x  |  2  |  2  |  1  |  5  |
    master   | 44  | 72  |  0  | 116 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 12
            host-crudini-0.9.6 | 4 
             host-libbpf-1.6.2 | 3 
      host-python-xmodem-0.5.0 | 3 
raw2rgbpnm-f28b903ca63b4c22... | 3 
rtmpdump-6f6bb1353fc84f4cc3... | 3 
    host-mender-artifact-4.4.2 | 2 
             host-rust-1.100.1 | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
               libglib2-2.90.2 | 2 
             open62541-v1.5.10 | 2 
                safeclib-3.9.1 | 2 
               asterisk-24.0.0 | 1 
                    atf-0.27.1 | 1 
             batman-adv-2025.4 | 1 
               binutils-2.46.1 | 1 
                  chawan-0.5.2 | 1 
              containerd-2.3.7 | 1 
                 crudini-0.9.6 | 1 
              erlang-26.2.5.21 | 1 
            gdk-pixbuf-2.42.12 | 1 
             gstreamer1-1.28.9 | 1 
                 haproxy-3.4.9 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
            host-go-src-1.27.5 | 1 
                  libbpf-1.6.2 | 1 
                 libjcat-0.2.3 | 1 
                 libpjsip-2.17 | 1 
                libressl-4.3.4 | 1 
             libucontext-1.3.3 | 1 
           libwebsockets-5.1.0 | 1 
                 linux-6.6.166 | 1 
                  linux-7.3.10 | 1 
        ltp-testsuite-20260930 | 1 
                    lua-ev-1.5 | 1 
                 openmpi-4.1.8 | 1 
        python-asttokens-3.0.2 | 1 
    python-async-timeout-5.0.1 | 1 
        python-automat-25.4.16 | 1 
               python-h2-4.4.1 | 1 
                   speex-1.2.1 | 1 
                 systemd-262.2 | 1 
               tipidee-0.0.5.1 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        asterisk-24.0.0         | NOK | https://autobuild.buildroot.org/results/21e884ff7ec90d2f8cec75915c1033df0f4299cb |     
   x86_64    |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/489fadf4b1a653cb90aae532c6b25ae831a59219 |     
powerpc64le  |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/75b6d0793ec80bddb6d3ad9c2babea0db761e374 |     
   x86_64    |        binutils-2.46.1         | NOK | https://autobuild.buildroot.org/results/c6d8a08bfd483cb7b6db4dd7140fba6113ab2a3e |     
    arm      |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/60aa2f232077616c1d233081bc158482237762dd |     
    arm      |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/3d2093ebc097b19a99463ec0f227a1e14a99d924 |     
    i686     |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/cbe1264c37370e6f681dd3630ab1acf71ba2b77c |     
    i686     |        erlang-26.2.5.21        | NOK | https://autobuild.buildroot.org/results/c32bf09a32413577c842f1dc6dea0734b5c1602b |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/a2e60516cc7f803ddeae1f5defb711cdea64fb5f | ORPH
powerpc64le  |       gstreamer1-1.28.9        | NOK | https://autobuild.buildroot.org/results/be7ea8bfed47c519b2d46bab568bd5afded8a54b | ORPH
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/f34ad6005acb57dcadb5cf8713768f3ae8532c2e |     
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/8426b1d587ccc65684b890a71e75d8fd913be897 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/e38d89f10f156b5421f5bb04cef8a6a065bc4186 |     
  aarch64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/d015899afb5895f1a099a6daf4395c0e363bf1f0 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/9e0c8272f0ab9e43a88d5e043bae066b4c5c24ba |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/b5ebe23cf7ae451dad0dd0f65f29b6f2960f7444 |     
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/5eacda18f6b3a3897a014fe9213b4405d9335e74 |     
  riscv64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/34991d242f0519fcd255bd49ea946f0eb34d52e7 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1726f6ee872e8ee058e98c2db390f44a144b240d |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/743dc3f7e7b86ead1fa252c7d6e5a73349281831 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/691a1865d77be89eaea8590261db8b47b5c93b77 |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/c4121546a8bf10cefe00ec6a897d5fe016fa3ff9 |     
   x86_64    |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/6d72af01312ef2d2f8c0d455c9c03d3226cdbd39 |     
  mips64el   |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/157b5eedb46df75a1775814ceaa35abbc3c894d1 |     
   x86_64    |    host-python-xmodem-0.5.0    | NOK | https://autobuild.buildroot.org/results/e29d55753c710d38f8eabb6dc3531fb9e323b992 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/e0128fd6e9bdb570539b17e7f4dbf57738bdd1a1 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/ffbb2dcb302344d973090d8ac64c0e67380bf13c |     
   x86_64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/d1f87dc36034bf6508383122c813de4b2aa3b046 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/8a9b5ab3e1d63fd47e7c06c210395b3fc737461a |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/c3062c2e82f7ed0f7a958a6b960fb6c470a71749 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/a991c9238c14262a83c1cc41febae1a78a9fdb76 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/2989b880083b5794a672cc14c836c305fccfb4e0 |     
  mips64el   |         libjcat-0.2.3          | NOK | https://autobuild.buildroot.org/results/d008f8cca0b96898578028b206b82bef0e70e2de |     
  mips64el   |         libpjsip-2.17          | NOK | https://autobuild.buildroot.org/results/602b7680012b547a3456021762f355f2307c5624 |     
    arm      |         libressl-4.3.4         | NOK | https://autobuild.buildroot.org/results/e7edd904b7bc6b48a566de216cab640a1c83822a | ORPH
powerpc64le  |       libucontext-1.3.3        | NOK | https://autobuild.buildroot.org/results/d005ab87bf7db05ce073a4a7ec65287e26e22f69 |     
  riscv64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/1cda2a3b73c91f7c1881779a06ca87b0c288effa |     
   x86_64    |         linux-6.6.166          | NOK | https://autobuild.buildroot.org/results/d10abb115e07c4df25ef27151ccf59e1121de45e | ORPH
   x86_64    |          linux-7.3.10          | NOK | https://autobuild.buildroot.org/results/cb419d5ba2375b3d7c6afdffe3c270c6490b17b7 | ORPH
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/5e1d5488afb9108b91a8fbbdbd92041eca5a54f7 |     
powerpc64le  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/88c9a7715795d0a9f71860dd2f9d2d5f747a42ae |     
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/98ba6af518e3dd35d85e6f929cd9056f048b49af | ORPH
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/33c92f227d417f4e3296c8d5746b19080f03ff50 | ORPH
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/3dfdc526d9d88e67a1b2d0bd59eb4174d96333eb |     
  aarch64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/714d1a520a3ba140aa5b38e48862dd9d28a4215b |     
powerpc64le  |   python-async-timeout-5.0.1   | NOK | https://autobuild.buildroot.org/results/181042f9786af401944626954aaa470bee982447 |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/a8580bbfe88698e9c4f8f543304238b0282240b3 |     
  aarch64    |        python-h2-4.4.1         | NOK | https://autobuild.buildroot.org/results/ea5025d5e3b3add73b098a7580024ae89a7e97e4 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/fdf7cc272978474b82e8d26201a3938c3d228df4 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/2b50dfbc4f58a1748a4e5890569f6a1b00dd8dd8 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/227b1acdcc8637e96491bdeb55a16ed156f728fb |     
  mips64el   | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/1e31947513119b66727e18562911abb8dbb8012b |     
    i686     | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/f85122ace5e0720a090ddda2919bc3b211df2ec4 |     
    i686     | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/f5a59c35be95fe5d1ac68561934b1620540b596f |     
  mips64el   |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/2821196c5a6f96e930f7f36176cbb6ae59dc416c |     
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/7d1754ed1b9d032741ae4d9c840b6ceae10edf0a |     
    arm      |          speex-1.2.1           | NOK | https://autobuild.buildroot.org/results/6b2dd4320045cc3225c86cafb96ef50c4a25a3c4 | ORPH
    i686     |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/6c4f3e54497f4b84cacff7d12be91971395ceff7 |     
    i686     |        tipidee-0.0.5.1         | NOK | https://autobuild.buildroot.org/results/915cbe5fc92442b089c3f128b6f2798ae4d3160a |     
    arc      |            unknown             | NOK | https://autobuild.buildroot.org/results/960f77a24a6b40be1bf8b1cc92014adb18c82116 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d6a3954d132e8fb053607c52564f56b526285a11 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/4d2acaeeab3a49705cef75791083fb44bc652252 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/5c3cb6ba3fe6665acf255fe0135a7b6e80c1930d |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/2dd209db197cd87ffc4bfcb415156da56c3d7559 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/74075a142fe1f907d9659e0454c8f8596e1c5cfe |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/e5db16d4eb6c5d597299007cf9c3aac82ec8a5fb |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/adb76df4eaf4e48da8ba7e24741cde4d3b48c57c |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/c56f90bc10104175997c2b000b6d26f1ddfc768e |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0242fbcd15fa2375189b0a67063a98255055f897 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/90065bd601e7d17717c955c6ea22841900999d81 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/31bf1ebb3858a58b27c77383bb5cbceffb71722c |     
  aarch64    |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/e3a12a5bf1157011b692e2430d24c4d7849d6673 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                  chawan-0.5.1 | 1 
             dahdi-linux-3.3.0 | 1 
                    util-linux | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/82533843f6ed9e9d47092341113a8bd7b46567d4 |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/4bfdbd209678824f9a420499299f3d34d190dd6d | ORPH
   mips64    |           util-linux           | TIM | https://autobuild.buildroot.org/results/33c81db770d53029fd40a164d2602aa816859c6b |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                     acl-2.4.0 | 1 
                  linux-7.1.13 | 1 
               linux-pam-1.7.2 | 1 
               tcf-agent-1.8.0 | 1 
ulog-0389d243352255f6182326... | 1 
ustream-ssl-5a81c108d20e247... | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/c19073efcdaf190ba2859011627fa3b55a7974fa |     
   x86_64    |          linux-7.1.13          | NOK | https://autobuild.buildroot.org/results/8b2fdfa97c99ce05b47f851c6cc1c67a3dbbd73a | ORPH
    i686     |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/50e6e201bca13acc7b128218122e4f591142f79b | ORPH
   x86_64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/4bc7652bff54d6c1e18be1a182a84a373eb81189 |     
  aarch64    | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/f609f0c4dbe1be551fad5f02d19e0e650e273de9 |     
powerpc64le  | ustream-ssl-5a81c108d20e247... | NOK | https://autobuild.buildroot.org/results/3654bf757ca27dcde9a1816d958899aba119d8a3 | ORPH


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                       unknown | 3 
              dropbear-2026.95 | 2 
host-netsurf-buildsystem-75... | 2 
     libphidget-2.1.9.20190409 | 2 
                   bird-2.15.1 | 1 
        host-python-lxml-5.3.0 | 1 
              host-rust-1.82.0 | 1 
 host-softether-4.30-9700-beta | 1 
                 logsurfer-1.8 | 1 
                  pdmenu-1.3.6 | 1 
python-remi-2022.7.27-37-g1... | 1 
                systemd-256.17 | 1 
x264-baee400fa9ced6f5481a72... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   arceb     |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/e84dd94df9f1a19430cc8c40b4ab0524475c6872 |     
  mips64el   |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/40c2ff97d94b7243fc55afe64afa3b5d57ff8afa |     
   arceb     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/ba7b775e8eef44636ea5fcfa5bc9372ca410a309 |     
  aarch64    | host-netsurf-buildsystem-75... | NOK | https://autobuild.buildroot.org/results/4a7445e98782eff6a58117437445652e558e8b07 | ORPH
  mips64el   | host-netsurf-buildsystem-75... | NOK | https://autobuild.buildroot.org/results/6294ef2697decca03cec927aeb54a1291e11c5de | ORPH
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/82a8998b9a50597994f1c32a1649a1c6b1e5cd24 |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/9d8f850fd73a195c4bd44d07dd4012f0ba2f5cab |     
   x86_64    | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/4a8d253bd00668aa07d3fff20a312094474d5124 |     
powerpc64le  |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/85877be18f74c1c40275ef232ba1c01f7ff74bdf |     
   x86_64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/cd8e7d97d50c2ef5d42bc8b2b6057711889bc576 |     
  aarch64    |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/de32636189f7ee9b7b52d39f71be72206d655e91 |     
  mips64el   |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/9453fb21f33ff27b5da62350804ae533efe9f786 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/478bc838d7fa0e4f45ba1e72e96b989e152c4846 |     
   x86_64    |         systemd-256.17         | NOK | https://autobuild.buildroot.org/results/1de40433646132b580773f7733dbcd3f4f072e92 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/b7a87af3f6f50d7c476b9a67b8dfedec11bf1232 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/1ee8f4f95aa95eb025b3266923a2f5a04fa22fc7 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/96b68091e0ee65bcfd1ccb53b110baa6a757f274 |     
    i686     | x264-baee400fa9ced6f5481a72... | NOK | https://autobuild.buildroot.org/results/e82aefa8d34657a45b7a6567af64bccbb546c265 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
