Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7BE606A323
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 04:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SwCRUv0y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL/ivgTx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30C78606E1;
	Wed,  2 Dec 2026 04:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AwD4WAdKkUIt; Wed,  2 Dec 2026 04:30:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E386E6072E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796185808;
	b=Xd77zanyMmrmAmxCOn0iEg+97HAdpqbMzqU0IwRRBHt0bUkpbwsQZuCFgLxRRjvdIjlj
	 H1omgXyfHDqg+KXwep4TXbyF4jhwFi2zirpSnnPpEdx2/eH7GN9mwhR84JMq8MD+7LSFM
	 dNWOB9Kyf1Jq4PCy+Ii0gGBixDidlWYXUijU2MIpKm3xyr/41q00TodYObdv1NMUboqX9
	 1rbJpmqxnj3U6sGsic217/ee49IYqM9mQ1wguXnp5gYoipy5Ko0rLVGuSzwVtmBTzwdqW
	 3dOIKXOcSXKgnVW3pivHkZl2/RiFM94XEdxtZMUehWOBHfvIrUwsqpRDDn43/HKPA2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796185808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=QZTE/bOhArAhFrZFt6I3wpFq65isuBm4qFUhWZhIStw=;
	b=J+23514M96ytE3xOMYuuCDNXork22qj4G2aJbIoLJ5foHUAt39UFnHw0hJFVppQPc3mP
	 XMLU1kW9XsQdixZgj+jL36Wwwb4jJXUBWZRJP9yUPXzvU01/TWiNSWhXF8XsyFmFRkNjz
	 gspBUhjmf2ec6vcMXfY7C16TimSKWER9j8/rpGai1TTP7xYYOcu9LalFt9CLxzSmzwXQ3
	 fnuQY9kxryI+MRXJ1YUm4m6KemFd262u/eyCXCiNEdVFd5oCvcXXlGfuQIblX3kTZPkMW
	 nn/0WY2DgA0jbrzFMmenKni2siVL2iAPW9wUpNX4ByKxAIRtXyQxMIN2TAP5dM55BRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xL/ivgTx";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796185808;
	bh=QZTE/bOhArAhFrZFt6I3wpFq65isuBm4qFUhWZhIStw=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SwCRUv0yaNz3UdUw44aWO7w03TvRonvsPFELZ7vlmMKRYezv0PqNoVdwHsD4Vzuvo
	 y/dOr60lteTOEDu3CrwgkpHyJLTU07NuE6yOxPogZpPpRkfxjaHkuhtbHVRX7hdzvG
	 YGZWafypaCKj9NwIaGwDaZsiJxEX5+xVeqNaNE/ioLdWz9aBb8H6hHG4Eljv9LCYOJ
	 pzRBhuP/LMLx7a4o+8x58f8Q5IK6T7axgk1r5/B2kdPWlbHLY+0FUZT7j/ITMvZqIG
	 ctQvMZX4AarlLdL3bYtPFz6D53JGFgw5YwoL8EivBLhxoInOXjzgy50qR746V0L0ia
	 y5bil67e+FjgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E386E6072E;
	Wed,  2 Dec 2026 04:30:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFC392BD
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 04:30:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 95AF96072E
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 04:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pQMPTg-k1uMP for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 04:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 28F5F606E1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=xL/ivgTx
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 28F5F606E1
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 04:30:03 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so129183895e9.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 20:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796185802; x=1796790602; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WpKNUi+g1WCtJH3r4tulXf812gWxElyYpsV1wPAMixk=;
 b=xL/ivgTxO8dirFw+mg7w2Jhyca6W98neM+rLT79boWlwJl0K7vca7c/47xE5UrxPAm
 gKOCaGc/LqMGQwBs6WvCtJduZ37K0KIofk4Wyrq2jXF4lAiexatKOwWp5NizxsSSHvAD
 sMULttBrHljnsRT+YvG46gO4/BMqLnctVxHHZLuwihJjjFzqUTSGbZWWhj8e/kHvebIN
 06IXhGas3jimK244ClF0asHVP4jUl9vQERr0kHFPoyOoh8aaqSeNp6DIpVb3/2u3h/jH
 IaELMEdC01TnPTi1tLUAYBnKdkEmEb0OyJf8fq3DtKkoJbYf4Mgewoi5WSbBMXZkjJ74
 S0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796185802; x=1796790602;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WpKNUi+g1WCtJH3r4tulXf812gWxElyYpsV1wPAMixk=;
 b=SSjTeOiVvo2QAGkt+TsfEbauVV4l/67f1cmqr28QKtTCNcjvFsXUU0QmyHqCOzhs/9
 j/8psqfzVUROaOHdVOkk2r4L2a3ihMz2GB4OeTy6dOgKTd6qd3G1sA4E6k7rpjlqrpUO
 krC1nV7d3WGFjgCrE4imFeEUK3yAf2JbvBhTSkqL3Mz2y1pn9m0GRQubvJ4ZebBUqMYG
 Xeh9+IqbpYpSnGPiKpVGS7wBkUvQR5VFBJ5jeaY6iHecAJ47QKUvUaCbiZB/LA1jcapg
 0BSviT1NDxRWqNGc85b4Tr0ZkX6Y1skQuTQUlZVOQmsjGh9fF20bWocNNiqbuVbpP+Jj
 kS4g==
X-Gm-Message-State: APuU4Z+bYobYeP1BV4ttrD+muSzhCIMi5YD65dymuotpKwhKezF98naE
 400lCtHvnXRXKuiGXg7YbCVX0iNDdYxWwDEuIqCJslVhdUpjYbQ0gW1AXn0cp0W6
X-Gm-Gg: AZFdTZcy/VcRfGWPjFDTORtEWCyx1vWzHoGcn6OWwRqGsyWn03UHn1QaYY0EOuVQ9Q9
 MT1LFDENKKX4tsfa/i2Fqz0I+l8AsYRzDQiaChYB4jcf9gFy77iMQus7fx0Upb3o45m7Wt5GzSI
 obGwztDShYuAdnUl9NfW0RNNiT44zccjpNGSngeNUVQd+KXdfTtGq5eJ55LBB26qyGBNQs/XxCF
 VgkZNSWlipm+C82ZNKGIHUM+0sP03JjgNezhuyjW14qnYaKutRIVlZptXYnSO5QwGlFUQUgA35/
 xFiL9yKAeRpi6z1gb2P+hRmBd84hH85a5od2DsxG9l4N5xLG6N0vSRd+LFuvKLV94PV61lhzrWC
 v5DATqa2PG4UvvRYUva/pUGKM17RgEgVRPySj7cIvoTyQyg2xPpdzEPPmRbUmYOsCB6e7MHZCfm
 PBIrCPWojB12rN9hOWayP9vvTrbmQARu2mZeIHVSpqSJiwiE19GOZnXOiRcJGUgMszjmtkPUmhz
 K1W5O7Jo09ThSfAbhy3KCjckIsRyZSRcr/QyRzZLA7xD8DS0p4sHm9mqIvVJF18HRRpklJYHpXP
 ihqIJVUSBG6laZDETqNwKcxEtSQSdoeCrjLuAtbR7UbKfR+9mrVYQg==
X-Received: by 2002:a05:600c:310f:b0:4b5:d95c:2378 with SMTP id
 5b1f17b1804b1-4bb8881f9b7mr813322515e9.34.1796185801769; 
 Tue, 01 Dec 2026 20:30:01 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9066f6e6sm549356065e9.3.2026.12.01.20.30.01
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 20:30:01 -0800 (PST)
Message-ID: <6b0f9ec9.7e3d83f3.50a22.68f8@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Wed, 02 Dec 2026 04:30:01 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-01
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-01
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  |  5  |  0  | 10  |
  2026.08.x  |  1  |  3  |  0  |  4  |
    master   | 26  | 37  |  0  | 63  |
     next    |  2  |  1  |  0  |  3  |

Classification of failures by reason for master
-----------------------------------------------

             host-libbpf-1.6.2 | 4 
                       unknown | 3 
                 glibmm-2.76.0 | 2 
                bpftool-v7.5.0 | 1 
                        chawan | 1 
         cloudflared-2026.10.4 | 1 
            dt-utils-2023.11.0 | 1 
            erofs-utils-1.8.10 | 1 
                   foot-1.28.0 | 1 
            gdk-pixbuf-2.42.12 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
              host-rust-1.99.1 | 1 
          host-xfsprogs-6.19.0 | 1 
                   iotools-1.8 | 1 
                 lcdproc-0.5.9 | 1 
                  libbpf-1.6.2 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
                libmad-0.15.1b | 1 
                   linux-7.3.7 | 1 
               linux-pam-1.7.2 | 1 
               madplay-0.15.2b | 1 
             open62541-v1.5.10 | 1 
                   perl-5.42.3 | 1 
               procps-ng-4.0.6 | 1 
                   rnnoise-0.2 | 1 
                   s6-2.13.1.0 | 1 
                    sbctl-0.18 | 1 
             superiotool-24.05 | 1 
                tpm2-tss-4.1.3 | 1 
                    which-2.23 | 1 
        wireless_tools-30.pre9 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/ac3cc1e2336de8df29f3c2de664c250ccc46a769 |     
    arm      |             chawan             | NOK | https://autobuild.buildroot.org/results/0ef9dcbef36456173548fa5531b7b5bd0a6b6007 |     
   x86_64    |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/bbf2701b42376914fffead43dc0abc6afd08df1a |     
powerpc64le  |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/97cca8690fbce5ba57d4c56419a0004f86352062 |     
   x86_64    |       erofs-utils-1.8.10       | NOK | https://autobuild.buildroot.org/results/becc9e680b4b319df34b4d0e3ea9063aa5140bbc |     
  mips64el   |          foot-1.28.0           | NOK | https://autobuild.buildroot.org/results/2d2b37118fe3e8e550f38a574a3d8a58e757a0bf | ORPH
  mips64el   |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/fa336a9a54cc7487ba96f6da0c33488d8f9e4bee | ORPH
   x86_64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/80d63b5695c8bad0a200e90b6cb14a76c64372fa |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/f3e6663402e6a5987712f49b9541c8b3d6b58736 |     
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/57eac55dce995fb1c5762e8f15c2a6150736b4e4 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/44fe1e187bb770e60490ac9823dfc24ccabdf9c9 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/6954465afc155be90fbda6ea4c6a26b14085ef9d |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/f95b15fcd7bb1d6a1ad2cc697c9e98a729d0e8c5 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/8e9a394ed99f24239f821033cbf85ffd5a9088fb |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/46b3ba653821627c1f7fcf88b3d6bfc9928822b7 |     
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/0b63908987fa5d7272c97c0f97a7e74d6404c927 | ORPH
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/13671a92343c0ef77f1a1efd807a7680f4d60bba |     
  mips64el   |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/2f6c177b934b17f43423eb8e558e8d96d441bb39 | ORPH
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/b241d9fa15dc0653c15f34d77101e6c88a5e7fcb |     
   x86_64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/01f75be314bb74c242834a383a42fd4778fd56d0 | ORPH
    arm      |         libmad-0.15.1b         | NOK | https://autobuild.buildroot.org/results/a28d030acdbde3472932d9d411d0b0b8f9b8c06d | ORPH
  aarch64    |          linux-7.3.7           | NOK | https://autobuild.buildroot.org/results/5d05512e080d7a05e1aa3706e0bdcb52ff8e288e | ORPH
 microblaze  |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/0d2cf7449c2c390fdf713d00a2e84247a2726e4f | ORPH
  mips64el   |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/de01232bfff5ef8b3737ea893d6a3a14da1c8811 | ORPH
  aarch64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/f5e954a8012ae7345c14585a94ba3781ac8fc71e | ORPH
   x86_64    |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/d91f8a0b8aae2fa38dba0cb584ace723f7ada078 |     
  mips64el   |        procps-ng-4.0.6         | NOK | https://autobuild.buildroot.org/results/f2695457006c3f150f81417824ce8561f74d0e11 | ORPH
  riscv64    |          rnnoise-0.2           | NOK | https://autobuild.buildroot.org/results/56ee81f41bf4d4f6c18dfb5e7392cb9e8d716e57 |     
  aarch64    |          s6-2.13.1.0           | NOK | https://autobuild.buildroot.org/results/05699760ad2c82e62d147e08d7dc176c68f46e52 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/484a3f986f9cc030711d437c47557c9d0c6f3b46 | ORPH
   x86_64    |       superiotool-24.05        | NOK | https://autobuild.buildroot.org/results/cfa6bd8f81fc76bf7777dc861e94f20dcbffe2e5 |     
   x86_64    |         tpm2-tss-4.1.3         | NOK | https://autobuild.buildroot.org/results/25ccfe3c614851d4b11b7f0a4b6f8c4e87bc62a2 | ORPH
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/a0d4bc73a2488b1ac9e372951290282b1bec522a |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3778cd8cd432cb7e6cb063700153787ccfa6270c |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/4f18ca42662bc7b837f01d76837991fe207803ed |     
   mipsel    |           which-2.23           | NOK | https://autobuild.buildroot.org/results/8bf0379801998b656ea3f5569dadefb7afed4bff | ORPH
   x86_64    |     wireless_tools-30.pre9     | NOK | https://autobuild.buildroot.org/results/55c871642ee9f1b037b27b62fedbc731052b13ad |     


Classification of failures by reason for next
---------------------------------------------

                       unknown | 1 


Detail of failures for next
---------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/116beb068f444ca10b7162fdecc0057cf41c0c46 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

            dt-utils-2023.11.0 | 1 
               firewalld-2.4.3 | 1 
                  redis-8.10.3 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/e0d4314706ef2d52a60dd301c17a2a1008b3eb67 |     
   x86_64    |        firewalld-2.4.3         | NOK | https://autobuild.buildroot.org/results/81f0b491a8e384a3aa690fa82a01f17e3503555a |     
    i686     |          redis-8.10.3          | NOK | https://autobuild.buildroot.org/results/7e8217ee5b6c3116d1ce25e6760cf3e573d6d492 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              host-rust-1.82.0 | 2 
                   dillo-3.0.5 | 1 
            gdk-pixbuf-2.42.12 | 1 
                linux-6.12.119 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          dillo-3.0.5           | NOK | https://autobuild.buildroot.org/results/8e263d8ca9a9bc73c64520b8822cb245f328c6dd | ORPH
    i686     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/fc18d2ab62fac0a6133df15f4f30b790c40c460d | ORPH
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/f78b63fe645b067b3c55cee7638dfece838bfbeb |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/0fdc0057de90648b884627ed24b063c85446295d |     
   x86_64    |         linux-6.12.119         | NOK | https://autobuild.buildroot.org/results/1236e81e30a72f2deb0598482b3707850e821f3b | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
